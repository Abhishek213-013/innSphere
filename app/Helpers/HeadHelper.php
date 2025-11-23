<?php

namespace App\Helpers;

use App\Models\AcHead;
use App\Models\AcTransaction;
use Illuminate\Support\Facades\DB;

class HeadHelper
{
    /**
     * Get net balance for a head (and its children) in an optional date range,
     * optionally excluding another head (and its children),
     * and optionally returning balances per child at a given level
     *
     * @param int|string $headIdOrName
     * @param string|null $startDate
     * @param string|null $endDate
     * @param int|string|null $excludeHeadIdOrName
     * @param int|null $childLevel - if given, returns array of balances for each child at this level
     * @return float|array
     */
    public static function headBalance($headIdOrName, $startDate = null, $endDate = null, $excludeHeadIdOrName = null, $childLevel = null)
    {
        // Resolve main head ID
        $head = is_numeric($headIdOrName) 
            ? AcHead::findOrFail($headIdOrName) 
            : AcHead::where('name', $headIdOrName)->firstOrFail();

        $headId = $head->id;

        // Resolve excluded head IDs
        $excludeIds = [];
        if ($excludeHeadIdOrName) {
            $exclude = is_numeric($excludeHeadIdOrName) 
                ? AcHead::findOrFail($excludeHeadIdOrName) 
                : AcHead::where('name', $excludeHeadIdOrName)->firstOrFail();

            $excludeIds = self::getAllChildrenIds($exclude->id);
            $excludeIds[] = $exclude->id;
        }

        // If no childLevel requested, return total sum
        if (!$childLevel) {
            $ids = self::getAllChildrenIds($headId);
            $ids[] = $headId;

            if ($excludeIds) {
                $ids = array_diff($ids, $excludeIds);
            }

            if (empty($ids)) return 0;

            $query = AcTransaction::whereIn('head_id', $ids);
            if ($startDate) $query->where('transaction_date', '>=', $startDate);
            if ($endDate) $query->where('transaction_date', '<=', $endDate);

            return (float) $query->select(DB::raw('COALESCE(SUM(transaction_amount_dr - transaction_amount_cr), 0) as balance'))
                                  ->value('balance');
        }

        // Otherwise, return array of balances per child at the requested level
        $childBalances = [];

        // Get all children at the given level
        $children = self::getChildrenAtLevel($head, $childLevel);

        foreach ($children as $child) {
            if (in_array($child->id, $excludeIds)) continue;

            $ids = self::getAllChildrenIds($child->id);
            $ids[] = $child->id;

            $query = AcTransaction::whereIn('head_id', $ids);
            if ($startDate) $query->where('transaction_date', '>=', $startDate);
            if ($endDate) $query->where('transaction_date', '<=', $endDate);

            $childBalances[$child->name] = (float) $query->select(DB::raw('COALESCE(SUM(transaction_amount_dr - transaction_amount_cr), 0) as balance'))
                                                          ->value('balance');
        }

        return $childBalances;
    }

    public static function headBalanceCr($headIdOrName, $startDate = null, $endDate = null, $excludeHeadIdOrName = null, $childLevel = null)
    {
        // Resolve main head ID
        $head = is_numeric($headIdOrName) 
            ? AcHead::findOrFail($headIdOrName) 
            : AcHead::where('name', $headIdOrName)->firstOrFail();

        $headId = $head->id;

        // Resolve excluded head IDs
        $excludeIds = [];
        if ($excludeHeadIdOrName) {
            $exclude = is_numeric($excludeHeadIdOrName) 
                ? AcHead::findOrFail($excludeHeadIdOrName) 
                : AcHead::where('name', $excludeHeadIdOrName)->firstOrFail();

            $excludeIds = self::getAllChildrenIds($exclude->id);
            $excludeIds[] = $exclude->id;
        }

        // If no childLevel requested, return total sum
        if (!$childLevel) {
            $ids = self::getAllChildrenIds($headId);
            $ids[] = $headId;

            if ($excludeIds) {
                $ids = array_diff($ids, $excludeIds);
            }

            if (empty($ids)) return 0;

            $query = AcTransaction::whereIn('head_id', $ids);
            if ($startDate) $query->where('transaction_date', '>=', $startDate);
            if ($endDate) $query->where('transaction_date', '<=', $endDate);

            return (float) $query->select(DB::raw('COALESCE(SUM(transaction_amount_cr - transaction_amount_dr), 0) as balance'))
                                  ->value('balance');
        }

        // Otherwise, return array of balances per child at the requested level
        $childBalances = [];

        // Get all children at the given level
        $children = self::getChildrenAtLevel($head, $childLevel);

        foreach ($children as $child) {
            if (in_array($child->id, $excludeIds)) continue;

            $ids = self::getAllChildrenIds($child->id);
            $ids[] = $child->id;

            $query = AcTransaction::whereIn('head_id', $ids);
            if ($startDate) $query->where('transaction_date', '>=', $startDate);
            if ($endDate) $query->where('transaction_date', '<=', $endDate);

            $childBalances[$child->name] = (float) $query->select(DB::raw('COALESCE(SUM(transaction_amount_cr - transaction_amount_dr), 0) as balance'))
                                                          ->value('balance');
        }

        return $childBalances;
    }

    /**
     * Recursively get all child head IDs of a given head
     */
    private static function getAllChildrenIds($headId)
    {
        $children = AcHead::where('parent_head_id', $headId)->get();
        $ids = [];

        foreach ($children as $child) {
            $ids[] = $child->id;
            $ids = array_merge($ids, self::getAllChildrenIds($child->id));
        }

        return $ids;
    }

    /**
     * Get children at a specific level relative to given head
     *
     * @param AcHead $head
     * @param int $level
     * @return array
     */
    private static function getChildrenAtLevel($head, $level)
    {
        if ($level <= 0) return [$head];

        $children = $head->children()->get();
        if ($level === 1) return $children->all();

        $result = [];
        foreach ($children as $child) {
            $result = array_merge($result, self::getChildrenAtLevel($child, $level - 1));
        }

        return $result;
    }
}

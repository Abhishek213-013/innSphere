# PHP Documentation Standards

## 1. Class Documentation

### 1.1 Basic Class Documentation
```php
/**
 * Class description in a single line.
 *
 * Detailed description of the class if needed.
 * Can span multiple lines.
 *
 * @package    App\Services
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
class FarmService
{
    // Class implementation
}
```

### 1.2 Class with Properties
```php
/**
 * Manages farm operations and related business logic.
 *
 * This service class handles all farm-related operations including
 * creation, updates, and management of farms and their resources.
 *
 * @package    App\Services
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
class FarmService
{
    /**
     * The farm repository instance.
     *
     * @var \App\Repositories\FarmRepository
     */
    protected $farmRepository;

    /**
     * The cache instance.
     *
     * @var \Illuminate\Cache\CacheManager
     */
    protected $cache;

    /**
     * Create a new farm service instance.
     *
     * @param  \App\Repositories\FarmRepository  $farmRepository
     * @param  \Illuminate\Cache\CacheManager    $cache
     * @return void
     */
    public function __construct(FarmRepository $farmRepository, CacheManager $cache)
    {
        $this->farmRepository = $farmRepository;
        $this->cache = $cache;
    }
}
```

### 1.3 Class with Methods
```php
/**
 * Manages farm operations and related business logic.
 *
 * This service class handles all farm-related operations including
 * creation, updates, and management of farms and their resources.
 *
 * @package    App\Services
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
class FarmService
{
    /**
     * Create a new farm.
     *
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     * @throws \App\Exceptions\FarmCreationException
     */
    public function createFarm(array $data): Farm
    {
        // Method implementation
    }

    /**
     * Update an existing farm.
     *
     * @param  int    $id    The farm ID
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     * @throws \App\Exceptions\FarmNotFoundException
     * @throws \App\Exceptions\FarmUpdateException
     */
    public function updateFarm(int $id, array $data): Farm
    {
        // Method implementation
    }

    /**
     * Get farm statistics.
     *
     * @param  int  $farmId  The farm ID
     * @return array{
     *     total_shades: int,
     *     total_livestock: int,
     *     total_production: float,
     *     last_updated: string
     * }
     */
    public function getFarmStatistics(int $farmId): array
    {
        // Method implementation
    }
}
```

## 2. Method Documentation

### 2.1 Basic Method Documentation
```php
/**
 * Method description in a single line.
 *
 * @param  string  $param1  Description of first parameter
 * @param  int     $param2  Description of second parameter
 * @return bool             Description of return value
 */
public function methodName(string $param1, int $param2): bool
{
    // Method implementation
}
```

### 2.2 Method with Multiple Parameters
```php
/**
 * Create a new inventory item.
 *
 * @param  string  $name         The name of the item
 * @param  string  $type         The type of item (feed/medicine/vaccine)
 * @param  float   $quantity     The quantity of the item
 * @param  string  $unit         The unit of measurement
 * @param  float   $unitPrice    The price per unit
 * @return \App\Models\InventoryItem
 * @throws \App\Exceptions\InvalidItemTypeException
 * @throws \App\Exceptions\InvalidQuantityException
 */
public function createInventoryItem(
    string $name,
    string $type,
    float $quantity,
    string $unit,
    float $unitPrice
): InventoryItem {
    // Method implementation
}
```

### 2.3 Method with Complex Return Type
```php
/**
 * Get farm production statistics.
 *
 * @param  int     $farmId    The farm ID
 * @param  string  $startDate The start date (Y-m-d)
 * @param  string  $endDate   The end date (Y-m-d)
 * @return array{
 *     total_eggs: int,
 *     total_meat: float,
 *     daily_production: array<string, array{
 *         date: string,
 *         eggs: int,
 *         meat: float
 *     }>,
 *     average_production: array{
 *         eggs: float,
 *         meat: float
 *     }
 * }
 */
public function getFarmProductionStats(
    int $farmId,
    string $startDate,
    string $endDate
): array {
    // Method implementation
}
```

## 3. Property Documentation

### 3.1 Basic Property Documentation
```php
/**
 * The farm repository instance.
 *
 * @var \App\Repositories\FarmRepository
 */
protected $farmRepository;

/**
 * The cache instance.
 *
 * @var \Illuminate\Cache\CacheManager
 */
protected $cache;
```

### 3.2 Property with Default Value
```php
/**
 * The maximum number of items per page.
 *
 * @var int
 */
protected $perPage = 20;

/**
 * The cache key prefix.
 *
 * @var string
 */
protected $cachePrefix = 'farm:';
```

## 4. Interface Documentation

### 4.1 Basic Interface Documentation
```php
/**
 * Interface for farm management operations.
 *
 * @package    App\Contracts
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
interface FarmManagementInterface
{
    /**
     * Create a new farm.
     *
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     */
    public function createFarm(array $data): Farm;

    /**
     * Update an existing farm.
     *
     * @param  int    $id    The farm ID
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     */
    public function updateFarm(int $id, array $data): Farm;
}
```

## 5. Trait Documentation

### 5.1 Basic Trait Documentation
```php
/**
 * Provides common functionality for farm-related models.
 *
 * @package    App\Traits
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
trait Farmable
{
    /**
     * Get the farm's total capacity.
     *
     * @return int
     */
    public function getTotalCapacity(): int
    {
        // Trait implementation
    }

    /**
     * Get the farm's current occupancy.
     *
     * @return int
     */
    public function getCurrentOccupancy(): int
    {
        // Trait implementation
    }
}
```

## 6. Documentation Tags Reference

### 6.1 Common Tags
```php
/**
 * @package    Package name
 * @author     Author name
 * @version    Version number
 * @since      Date
 * @var        Type description
 * @param      Type $name Description
 * @return     Type description
 * @throws     Exception description
 * @see        Reference to other documentation
 * @link       URL reference
 * @deprecated Version number
 */
```

### 6.2 Type Hints
```php
/**
 * @param  string|int  $param  Description
 * @return array<string, mixed>
 * @return \App\Models\Farm|null
 * @return void
 * @return never
 */
```

## 7. Best Practices

1. **Consistency**
   - Use consistent formatting
   - Follow PSR-12 standards
   - Maintain consistent terminology

2. **Completeness**
   - Document all public methods
   - Include all parameters
   - Specify return types
   - Document exceptions

3. **Clarity**
   - Use clear, concise language
   - Provide examples when needed
   - Explain complex logic
   - Document side effects

4. **Maintenance**
   - Keep documentation up to date
   - Review documentation regularly
   - Update when code changes
   - Remove deprecated documentation

## 8. Example Implementation

```php
<?php

namespace App\Services;

use App\Models\Farm;
use App\Repositories\FarmRepository;
use App\Exceptions\FarmException;
use Illuminate\Cache\CacheManager;

/**
 * Manages farm operations and related business logic.
 *
 * This service class handles all farm-related operations including
 * creation, updates, and management of farms and their resources.
 * It provides methods for managing farm inventory, livestock, and
 * production tracking.
 *
 * @package    App\Services
 * @author     HM Emrul
 * @version    1.0
 * @since      2025-05-25
 */
class FarmService
{
    /**
     * The farm repository instance.
     *
     * @var \App\Repositories\FarmRepository
     */
    protected $farmRepository;

    /**
     * The cache instance.
     *
     * @var \Illuminate\Cache\CacheManager
     */
    protected $cache;

    /**
     * Create a new farm service instance.
     *
     * @param  \App\Repositories\FarmRepository  $farmRepository
     * @param  \Illuminate\Cache\CacheManager    $cache
     * @return void
     */
    public function __construct(FarmRepository $farmRepository, CacheManager $cache)
    {
        $this->farmRepository = $farmRepository;
        $this->cache = $cache;
    }

    /**
     * Create a new farm.
     *
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     * @throws \App\Exceptions\FarmCreationException
     */
    public function createFarm(array $data): Farm
    {
        // Method implementation
    }

    /**
     * Update an existing farm.
     *
     * @param  int    $id    The farm ID
     * @param  array  $data  The farm data
     * @return \App\Models\Farm
     * @throws \App\Exceptions\FarmNotFoundException
     * @throws \App\Exceptions\FarmUpdateException
     */
    public function updateFarm(int $id, array $data): Farm
    {
        // Method implementation
    }

    /**
     * Get farm statistics.
     *
     * @param  int  $farmId  The farm ID
     * @return array{
     *     total_shades: int,
     *     total_livestock: int,
     *     total_production: float,
     *     last_updated: string
     * }
     */
    public function getFarmStatistics(int $farmId): array
    {
        // Method implementation
    }
}
``` 
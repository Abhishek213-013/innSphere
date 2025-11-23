<?php

namespace App\Helpers;

class DateFormatConverter
{
    public static function toDateFnsFormat($format)
    {
        $map = [
            'd' => 'dd',
            'D' => 'EEE',
            'j' => 'd',
            'l' => 'EEEE',
            'm' => 'MM',
            'M' => 'MMM',
            'n' => 'M',
            'F' => 'MMMM',
            'y' => 'yy',
            'Y' => 'yyyy',
        ];

        return preg_replace_callback('/[a-zA-Z]/', function ($matches) use ($map) {
            return $map[$matches[0]] ?? $matches[0];
        }, $format);
    }
}

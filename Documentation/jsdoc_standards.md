# JSDoc Standards Documentation

## 1. Component Documentation

### 1.1 Basic Component Documentation
```javascript
/**
 * @component FarmDashboard
 * @description Main dashboard component for farm management and monitoring
 * @author HM Emrul
 * @version 1.0
 * @since 2025-05-25
 */
export default {
  name: 'FarmDashboard',
  // Component implementation
}
```

### 1.2 Component with Props and Events
```javascript
/**
 * @component LivestockCard
 * @description Card component for displaying livestock information
 * @author HM Emrul
 * @version 1.0
 * @since 2025-05-25
 * 
 * @example
 * <LivestockCard
 *   :livestock="livestockData"
 *   @update="handleUpdate"
 *   @delete="handleDelete"
 * />
 */
export default {
  name: 'LivestockCard',
  // Component implementation
}
```

## 2. Method Documentation

### 2.1 Basic Method Documentation
```javascript
/**
 * Fetches farm data from the API
 * 
 * @async
 * @function fetchFarmData
 * @param {number} farmId - The ID of the farm to fetch
 * @returns {Promise<Object>} The farm data object
 * @throws {Error} If the API request fails
 */
async function fetchFarmData(farmId) {
  // Method implementation
}
```

### 2.2 Method with Complex Parameters
```javascript
/**
 * Updates livestock information
 * 
 * @function updateLivestock
 * @param {Object} livestockData - The livestock data to update
 * @param {number} livestockData.id - The livestock ID
 * @param {string} livestockData.name - The livestock name
 * @param {string} livestockData.type - The livestock type
 * @param {Object} livestockData.health - Health information
 * @param {boolean} livestockData.health.vaccinated - Vaccination status
 * @param {string} livestockData.health.lastCheckup - Last checkup date
 * @returns {Promise<Object>} Updated livestock data
 * @throws {ValidationError} If the data is invalid
 */
async function updateLivestock(livestockData) {
  // Method implementation
}
```

## 3. Prop Documentation

### 3.1 Basic Prop Documentation
```javascript
/**
 * @component InventoryItem
 */
export default {
  name: 'InventoryItem',
  props: {
    /**
     * The item's unique identifier
     * @type {number}
     * @required
     */
    id: {
      type: Number,
      required: true
    },
    /**
     * The name of the inventory item
     * @type {string}
     * @required
     */
    name: {
      type: String,
      required: true
    }
  }
}
```

### 3.2 Prop with Validation
```javascript
/**
 * @component FeedStock
 */
export default {
  name: 'FeedStock',
  props: {
    /**
     * The current stock level
     * @type {number}
     * @required
     * @min 0
     * @max 1000
     */
    stockLevel: {
      type: Number,
      required: true,
      validator: value => value >= 0 && value <= 1000
    },
    /**
     * The type of feed
     * @type {string}
     * @required
     * @enum {string} ['grain', 'pellets', 'mash']
     */
    feedType: {
      type: String,
      required: true,
      validator: value => ['grain', 'pellets', 'mash'].includes(value)
    }
  }
}
```

## 4. Event Documentation

### 4.1 Basic Event Documentation
```javascript
/**
 * @component FarmForm
 */
export default {
  name: 'FarmForm',
  methods: {
    /**
     * Emits when the form is submitted
     * @event submit
     * @property {Object} formData - The submitted form data
     * @property {string} formData.name - Farm name
     * @property {string} formData.location - Farm location
     * @property {number} formData.capacity - Farm capacity
     */
    handleSubmit() {
      this.$emit('submit', {
        name: this.name,
        location: this.location,
        capacity: this.capacity
      })
    }
  }
}
```

### 4.2 Event with Multiple Parameters
```javascript
/**
 * @component LivestockTracker
 */
export default {
  name: 'LivestockTracker',
  methods: {
    /**
     * Emits when livestock status changes
     * @event status-change
     * @property {number} id - The livestock ID
     * @property {string} status - The new status
     * @property {Object} details - Additional status details
     * @property {string} details.reason - Reason for status change
     * @property {string} details.notes - Additional notes
     */
    updateStatus() {
      this.$emit('status-change', {
        id: this.livestockId,
        status: this.newStatus,
        details: {
          reason: this.reason,
          notes: this.notes
        }
      })
    }
  }
}
```

## 5. Type Definitions

### 5.1 Basic Type Definitions
```javascript
/**
 * @typedef {Object} FarmData
 * @property {number} id - The farm ID
 * @property {string} name - The farm name
 * @property {string} location - The farm location
 * @property {number} capacity - The farm capacity
 * @property {Array<LivestockData>} livestock - List of livestock
 */

/**
 * @typedef {Object} LivestockData
 * @property {number} id - The livestock ID
 * @property {string} type - The livestock type
 * @property {string} status - The livestock status
 * @property {Object} health - Health information
 */
```

### 5.2 Complex Type Definitions
```javascript
/**
 * @typedef {Object} InventoryItem
 * @property {number} id - The item ID
 * @property {string} name - The item name
 * @property {string} type - The item type
 * @property {Object} stock - Stock information
 * @property {number} stock.quantity - Current quantity
 * @property {string} stock.unit - Unit of measurement
 * @property {Object} pricing - Pricing information
 * @property {number} pricing.unitPrice - Price per unit
 * @property {string} pricing.currency - Currency code
 */

/**
 * @typedef {Object} ProductionStats
 * @property {Object} daily - Daily production statistics
 * @property {number} daily.eggs - Daily egg production
 * @property {number} daily.meat - Daily meat production
 * @property {Object} monthly - Monthly production statistics
 * @property {number} monthly.eggs - Monthly egg production
 * @property {number} monthly.meat - Monthly meat production
 */
```

## 6. Best Practices

### 6.1 Documentation Structure
1. Always start with a component description
2. Document all props with types and requirements
3. Document all events with parameters
4. Use type definitions for complex objects
5. Include examples for complex components

### 6.2 Type Safety
1. Use specific types instead of `any`
2. Define interfaces for complex objects
3. Use union types when appropriate
4. Document nullable/optional properties
5. Include validation rules in prop documentation

### 6.3 Code Organization
1. Group related props together
2. Document methods in logical order
3. Use consistent formatting
4. Include cross-references when needed
5. Keep documentation up to date

### 6.4 Examples
1. Provide realistic examples
2. Include edge cases
3. Show common usage patterns
4. Document error cases
5. Include type information in examples

## 7. Example Implementation

```javascript
/**
 * @component FarmManagement
 * @description Main component for farm management operations
 * @author HM Emrul
 * @version 1.0
 * @since 2025-05-25
 * 
 * @example
 * <FarmManagement
 *   :farm-id="123"
 *   :show-stats="true"
 *   @update="handleUpdate"
 *   @delete="handleDelete"
 * />
 */
export default {
  name: 'FarmManagement',
  
  props: {
    /**
     * The farm's unique identifier
     * @type {number}
     * @required
     */
    farmId: {
      type: Number,
      required: true
    },
    
    /**
     * Whether to show statistics
     * @type {boolean}
     * @default false
     */
    showStats: {
      type: Boolean,
      default: false
    }
  },
  
  methods: {
    /**
     * Fetches farm data from the API
     * @async
     * @returns {Promise<FarmData>} The farm data
     * @throws {Error} If the API request fails
     */
    async fetchFarmData() {
      // Method implementation
    },
    
    /**
     * Updates farm information
     * @param {Object} data - The farm data to update
     * @emits {update} When farm is updated
     * @emits {error} When update fails
     */
    updateFarm(data) {
      // Method implementation
    }
  }
}
``` 
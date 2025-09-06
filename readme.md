# 🔥 OLD_LIGHTER  
*No need to shoot a weapon to ignite fuel — this lighter does the job for you.*  

---

## ✨ Main Features  
- ⛽ **Intuitive use**: light spilled fuel directly with your lighter straight from inventory.  
- 🚫 **Built‑in safety**: you can’t light a fire without fuel on the ground.  
- ⌚ **Realistic behavior**: fuel evaporates after a set time *(configurable in `shared/config.lua`)*.  
- 📧 **Notifications**:  on every action *(can be disabled in `shared/config.lua`)*.  
- 🙆‍♂️ **Immersive animations**.  

---

## 📜 Dependencies  
- [ox_inventory](https://overextended.dev/ox_inventory)  
- [ox_lib](https://overextended.dev/ox_lib)  

---

## 🕹️ How to Use  
1. Pour fuel on the ground.  
2. Use your lighter from the inventory.  
3. Watch the flames come alive — just… don’t stand too close.  

---

## 🛠️ Installation  
1. Place the `old_lighter` resource inside your `resources` folder.  
2. Add the item inside **`ox_inventory/data/items.lua`**:  

```lua
['lighter'] = {
    label = 'Lighter',
    weight = 0,
    stack = true,
    close = true,
    consume = 0,
    client = {
        export = 'old_lighter.lighter'
    },
},
```

3. Start the resource by adding it to your server config:  
```cfg
ensure old_lighter
```  
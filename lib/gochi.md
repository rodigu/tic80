# Gochi

Gochi is an ECS library for making Tic80 games.
It works more as a base definition of types and structures.
The systems may

## Components

Components are mainly defined by the data they hold.
To define a new component type, extend the base `Cmp` class:

```lua
---@class Tst: Cmp
---@field n number
```

The entity class `Ety` and the `Sys` system class definition both use a generic for components. So functions defined by each system may use custom components with entity class definitions:

```lua
---@alias TestEty Ety<Tst>
---@alias TestSys Sys<Tst>
```

## Systems

### Registering entities

The `rg_ety` function registers a component to an entity and to a system.

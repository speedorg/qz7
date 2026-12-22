using Unity.Entities;

namespace Demo
{
    public struct Counter : IComponentData { public int Value; }
    public struct Rate : IComponentData { public int PerTick; }
    public struct Tag : IComponentData { }
}

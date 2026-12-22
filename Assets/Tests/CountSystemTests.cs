using NUnit.Framework;
using Unity.Entities;

namespace Demo.Tests
{
    public class CountSystemTests
    {
        [Test]
        public void ThreeTicksAddThreeTimesTheRate()
        {
            using var world = new World("test");
            var system = world.CreateSystem<CountSystem>();
            var e = world.EntityManager.CreateEntity(typeof(Counter), typeof(Rate));
            world.EntityManager.SetComponentData(e, new Rate { PerTick = 2 });
            for (int i = 0; i < 3; i++) system.Update(world.Unmanaged);
            Assert.AreEqual(7, world.EntityManager.GetComponentData<Counter>(e).Value);
        }
    }
}

using Unity.Burst;
using Unity.Entities;

namespace Demo
{
    [BurstCompile]
    public partial struct CountSystem : ISystem
    {
        [BurstCompile]
        public void OnUpdate(ref SystemState state)
        {
            foreach (var (counter, rate) in SystemAPI.Query<RefRW<Counter>, RefRO<Rate>>())
                counter.ValueRW.Value += rate.ValueRO.PerTick;
        }
    }
}

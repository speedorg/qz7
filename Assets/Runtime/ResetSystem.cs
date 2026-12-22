using Unity.Entities;

namespace Demo
{
    public partial struct ResetSystem : ISystem
    {
        public void OnUpdate(ref SystemState state)
        {
            foreach (var rate in SystemAPI.Query<RefRW<Rate>>())
                if (rate.ValueRO.PerTick < 0) rate.ValueRW.PerTick = 0;
        }
    }
}

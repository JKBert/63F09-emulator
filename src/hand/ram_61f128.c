#include "hand/ram_61f128.h"

void ram_61f128_create(vs_kernel *k, ram_61f128_t *self, const char *path, int64_t sync_b, vs_sig *memclk, vs_sig *rw,
                       vs_sig *address, vs_sig *data_in, vs_sig *data_out, vs_sig *memclk2, vs_sig *rw2,
                       vs_sig *address2, vs_sig *data_in2, vs_sig *data_out2, vs_sig *valid_addr,
                       vs_sig *valid_addr2)
{
    ramcore_create_bank(k, &self->core, path, 8, memclk, rw, address, data_in, data_out, valid_addr,
                   memclk2, rw2, address2, data_in2, data_out2, valid_addr2);
    if (sync_b)
    {
        ramcore_set_sync_b(k, &self->core);
    }
}

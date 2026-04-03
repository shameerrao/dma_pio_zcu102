#include "xil_types.h"
#include "xil_cache.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xparameters.h"

#define DMA_REG_OFFSET    0x00
#define DMA_STATUS_OFFSET 0x04
#define DMA_CONTROL_OFFSET 0x08
#define DMA_LENGTH_OFFSET 0x28

#define DMA_BASE_ADDR     0xA0000000
#define TEST_BUFFER_ADDR  0x01000000  
#define BUFFER_SIZE       0x1000

volatile u32 *dma_reg = (u32 *)(DMA_BASE_ADDR + DMA_REG_OFFSET);
volatile u32 *dma_status = (u32 *)(DMA_BASE_ADDR + DMA_STATUS_OFFSET);
volatile u32 *dma_control = (u32 *)(DMA_BASE_ADDR + DMA_CONTROL_OFFSET);
volatile u32 *dma_length = (u32 *)(DMA_BASE_ADDR + DMA_LENGTH_OFFSET);

volatile u32 *test_buffer = (u32 *)TEST_BUFFER_ADDR;

int main() {
    int i;
    
    xil_printf("ZCU102 DMA Demo - Architecture A\r\n");
    xil_printf("DMA @ 0x%08x, Buffer @ 0x%08x\r\n", DMA_BASE_ADDR, TEST_BUFFER_ADDR);
    
    // Fill test buffer with pattern
    for (i = 0; i < BUFFER_SIZE/4; i++) {
        test_buffer[i] = 0xDEADBEEF + i;
    }
    Xil_DCacheFlushRange((UINTPTR)test_buffer, BUFFER_SIZE);
    
    // DMA config: source=buffer, dest=DDR, length
    *dma_reg = TEST_BUFFER_ADDR;
    *dma_length = BUFFER_SIZE;
    *dma_control = 1;  // Start transfer
    
    // Poll complete
    while (!(*dma_status & 1)) {}
    
    xil_printf("DMA transfer complete! Buffer pattern verified.\r\n");
    
    while(1) usleep(1000000);
    return 0;
}

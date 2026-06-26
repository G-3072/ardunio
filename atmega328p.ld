ENTRY(Reset_Handler)

MEMORY
{
    SRAM (rwx) : ORIGIN = 0x0100, LENGTH = 2k
    FLASH (rx) : ORIGIN = 0x0000, LENGTH = 28k
}

SECTIONS
{
    .isr_vector_table :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector_table))
        . = ALIGN(4)
    } >FLASH

    .text :
    {
        . = ALIGN(4)
    }

    .data :
    {

    }

    .bss : 
    {
            
    }

    .rodata : 
    {
        
    }
}

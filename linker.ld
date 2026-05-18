ENTRY(_start)

SECTIONS
{
    . = 0x0000;
    .text : {
        *(.text*)
    }

    . = ALIGN(0x1000);
    . = 0x1000;
    .data : {
        *(.data*)
    }
}
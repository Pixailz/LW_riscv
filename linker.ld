ENTRY(_start)

SECTIONS
{
    . = 0x0000;
    .text : {
        *(.text*)
    }

    . = ALIGN(0x4);
    . = 0x100;
    .data : {
        *(.data*)
    }
}
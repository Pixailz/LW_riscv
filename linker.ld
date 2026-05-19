ENTRY(_start)

MEMORY
{
	ROM (rx)  : ORIGIN = 0x00000000, LENGTH = 0x00001000
	RAM (rwx) : ORIGIN = 0x00001000, LENGTH = 0x0000F000
}

SECTIONS
{
	.text :
	{
		*(.text.start)
		*(.text*)
		*(.rodata*)
	} > ROM

	.data :
	{
		__data_start = .;
		*(.data*)
		__data_end = .;
	} > RAM

	.bss :
	{
		__bss_start = .;
		*(.bss*)
		*(COMMON)
		__bss_end = .;
	} > RAM

	. = ALIGN(16);
	__stack_bottom = .;
	. += 0x400;
	__stack_top = .;
}
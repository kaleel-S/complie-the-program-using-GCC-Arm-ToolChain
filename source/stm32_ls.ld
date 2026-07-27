

_Min_Heap_Size = 0x200; /* required amount of heap */
_Min_Stack_Size = 0x400; /* required amount of stack */
MEMORY
{
	FLASH	(rx) 	: ORIGIN = 0x08000000, 	LENGTH = 1M
	SRAM	(rwx) 	: ORIGIN = 0x20000000,	LENGTH = 128K
    CCMRAM  (xrw)   : ORIGIN = 0x10000000,  LENGTH = 64K

}

_estack = ORIGIN(SRAM) + LENGTH(SRAM);

SECTIONS
{
	.isr_vector :
	{
		KEEP(*(.isr_vector))
		 . = ALIGN(4); 
	
	}>FLASH
	
	.text :
	{
		 . = ALIGN(4);
		/* KEEP(*(.isr_vector)) */ 
		*(.text)
				
		*(.text.*) 
	    . = ALIGN(4);
	    _etext = .;
	    
	}>FLASH



	.rodata :
	{
		 . = ALIGN(4);
		*(.rodata)
	    *(.rodata.*)
	    _erodata = .;
	    
	}>FLASH

			
	_la_data = LOADADDR(.data);

	.data :
	{
	    . = ALIGN(4);
		_sdata = .;
		__data_start__ = .;  /* Added for standard C runtime */
		*(.data)
		*(.data.*)
		. = ALIGN(4);
		_edata = .; 
		__data_end__ = .;    /* Added for standard C runtime */
	}>SRAM AT>FLASH
	
	.bss :
	{
		 . = ALIGN(4);	
		_sbss = .;
		__bss_start__ = .;   /* Added for standard C runtime */
		*(.bss)
		*(.bss.*)
		*(COMMON)            /* Added to catch common uninitialized global variables */
		. = ALIGN(4);
		_ebss = .;
		__bss_end__ = .;     /* Added for standard C runtime */
			
	}>SRAM
	
	  _siccmram = LOADADDR(.ccmram);

    .ccmram :
    {
        . = ALIGN(4);
        _sccmram = .;
        
		*(.ccmram)
        *(.ccmram.*)

        . = ALIGN(4);
        _eccmram = .;
    } > CCMRAM AT > FLASH

    
    ._user_heap_stack :
	{
	    . = ALIGN(8);
	
	    PROVIDE(end = .);
	    PROVIDE(_end = .);
	
	    . = . + _Min_Heap_Size;
	    . = . + _Min_Stack_Size;
	
	    . = ALIGN(8);
	} >SRAM
	  	
	_end = .;
}

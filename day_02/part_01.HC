U32 RunToWaypoint(U8* program, U8* input) {
    U32 count = 1;
    U8* orig_input = input;
    input++;
    while(*program != '\0') {
        if(*input==*program) 
            program++;
        if(*program!='\0')
            count++;
        input++;
        if(*input == '\0')
            input=orig_input;
    }
    return count;
}


U0 ReadInput(U8 **string, U8 *input) {
    I64 size;
    U8 *buffer = FileRead(input, &size);
    U32 count = 0;
    U8 *ptr = buffer;

    while (ptr < buffer + size && *ptr != '\n') {
        ptr++;
    }
    if (ptr < buffer + size)
        *ptr = 0;

    *string=buffer;
}

U0 main() {

   U8* input = "roygbv";
   U8* program = malloc(sizeof(U8)*917);
   ReadInput(&program, "./input.txt");
   "%d\n",RunToWaypoint(program, input);
   
}

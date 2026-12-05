U32 StrToU32(U8 *str)
{
    U32 result = 0;

    while (*str >= '0' && *str <= '9')
    {
        result = result * 10 + (*str - '0');
        str++;
    }

    return result;
}

U0 ReadInput(U32 result[], U8 *input)
{
    I64 size;
    U8 *buffer = FileRead(input, &size);
    U32 count = 0;
    U8 *ptr = buffer;

    while (ptr < buffer + size) {
        U8 *line = ptr;
        while (ptr < buffer + size && *ptr != '\n')
            ptr++;

        *ptr = 0;
        result[count++] = StrToU32(line);
        ptr++;
    }
    Free(buffer);
}

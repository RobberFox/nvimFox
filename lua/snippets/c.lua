local mysnips = {}

mysnips[#mysnips+1] = s({ trig="inc" }, { c(1, {
	fmt("#include <{}>", { r(1, "text") }),
	fmta([[#include "<>"]], { r(1, "text") })
})}, {
	stored = { ["text"] = i(1, "stdio.h") }
})
mysnips[#mysnips+1] = s({ trig = "arrpt" }, fmt([[
void array_printf(int arr[], int size) {{
	printf("[ ");
	for (int i = 0; i < size; ++i) {{
		printf("%d ", arr[i]);
	}}
	printf("]\n");
}}
]], {}))

mysnips[#mysnips+1] = s({ trig = "main" }, fmt([[
#include <stdio.h>

int main(void) {{
	{}
}}
]], { i(1) }))

return mysnips

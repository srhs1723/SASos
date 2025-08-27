#include <efi.h>
#include <efilib.h>

void draw_progress_bar(UINTN percentage) {
    UINTN bar_width = 50;
    UINTN progress = (percentage * bar_width) / 100;
    UINTN i;

    Print(L"[");
    for (i = 0; i < bar_width; ++i) {
        if (i < progress) {
            Print(L"#");
        } else {
            Print(L" ");
        }
    }
    Print(L"] %d%%\r", percentage);
}

EFI_STATUS
EFIAPI
efi_main (EFI_HANDLE ImageHandle, EFI_SYSTEM_TABLE *SystemTable)
{
    UINTN i;

    InitializeLib(ImageHandle, SystemTable);
    uefi_call_wrapper(ST->ConOut->ClearScreen, 1, ST->ConOut);

    Print(L"            ____   ____    ____  \n");
    Print(L"           / ___) / ___)  / ___) \n");
    Print(L"          ( (___ ( (___  ( (___  \n");
    Print(L"           \\___ \\ \\___ \\  \\___ \\ \n");
    Print(L"          ____))  ____))  ____)) \n");
    Print(L"         (____/  (____/  (____/  \n\n");


    for (i = 0; i <= 100; ++i) {
        draw_progress_bar(i);
        uefi_call_wrapper(BS->Stall, 1, 20000); // Stall for 20ms
    }

    Print(L"\n\nWelcome to SAS OS!\n");
    Print(L"Exiting in 5 seconds...\n");

    uefi_call_wrapper(BS->Stall, 1, 5000000); // Stall for 5 seconds

    return EFI_SUCCESS;
}

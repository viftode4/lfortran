program format_bw_large_01
implicit none
character(len=140) :: s
integer :: i
i = 5
! m > 64 used to write past the 65-byte binary buffer in the runtime
write(s, "(b140.130)") i
if (s /= repeat(' ', 10) // repeat('0', 127) // '101') error stop 1
write(s, "(b100.90)") i
if (s(1:100) /= repeat(' ', 10) // repeat('0', 87) // '101') error stop 2
print *, "ok"
end program

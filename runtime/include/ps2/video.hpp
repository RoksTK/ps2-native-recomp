#pragma once
#include <cstdint>

namespace ps2 {
// Display-only options, independent of emulated GS state and save states.
// bit 0: edge antialiasing.
// bit 2: sharp enlargement (cubic plus light contrast-adaptive sharpening), the other two bits are not used with it.
// bit 1: soft enlargement (a smooth blend everywhere) instead of the sharp one (hard pixels, only their borders blend).
void set_video_options(std::uint32_t options);
std::uint32_t video_options();
// The inner resolution: 1 to kMaxScale times the PS2's own each way (8x: 4096 x 3584 for a 512 x 448 picture, wide enough for a
// 16:9 picture at 3840 x 2160 from the 512 pixels the game draws across).
inline constexpr std::uint32_t kMaxScale = 8u;
void set_video_scale(std::uint32_t scale);
std::uint32_t video_scale();
}

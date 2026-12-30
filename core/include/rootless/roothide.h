// The parts of roothide.h the core uses, for a rootless jailbreak: the prefix is always /var/jb.
#ifndef ROOTHIDE_H
#define ROOTHIDE_H
#include <string.h>
#import <Foundation/Foundation.h>

// Like the real one, the C version returns a buffer that the next call may overwrite.
static inline const char *jbroot(const char *path) {
    static __thread char buffer[1024];
    strlcpy(buffer, "/var/jb", sizeof(buffer));
    strlcat(buffer, path, sizeof(buffer));
    return buffer;
}
static inline NSString *__attribute__((overloadable)) jbroot(NSString *path) { return [@"/var/jb" stringByAppendingString:path]; }
#endif

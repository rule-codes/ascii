#if Parser
    #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
        extension Swift.Float16: ASCII.Decimal.Float.Value {}
    #endif
#endif

' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses ClassLoader NativeLibraryClassLoader Constructor CommonStrings Method_ Exception JSystem

Type NativeLibraryHelperWrapper Extends JObject
    Field libraryName_NativeLibraryHelperWrapper:String
    Field loader_NativeLibraryHelperWrapper:ClassLoader
    Field anyType_NativeLibraryHelperWrapper:Object
    

    Method jinit_NativeLibraryHelperWrapper:NativeLibraryHelperWrapper(libraryName:String)
        Self.setLibraryName(libraryName)
        Return Self
    End Method
    

    Method load()
        Local params:Object[] = New Object[1]
        params[0] = Self.getLibraryName()
        Local classes:String[] = New String[1]
        classes[0] = JR.className(Self.getLibraryName())
        Self.loader_NativeLibraryHelperWrapper = New NativeLibraryClassLoader.jinit_NativeLibraryClassLoader(ClassLoader_S.getSystemClassLoader())
        Local myClass:String = Self.loader_NativeLibraryHelperWrapper.loadClass("dynamic.NativeLibraryHelper")
        Local constructor_l:Constructor = myClass.getConstructor(classes)
        Self.anyType_NativeLibraryHelperWrapper = constructor_l.newInstance(params)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local method__l:Method_ = JR.className(Self.anyType_NativeLibraryHelperWrapper).getMethod(commonStrings_l.LOAD, Null)
        method__l.invoke(Self.anyType_NativeLibraryHelperWrapper, Null)
    End Method
    

    Method unload()
        Self.anyType_NativeLibraryHelperWrapper = Null
        Self.loader_NativeLibraryHelperWrapper = Null
        JSystem_S.gc()
        JSystem_S.gc()
    End Method
    

    Method toString:String()
        Return ("Library: " + Self.getLibraryName())
    End Method
    

    Method getLibraryName:String()
        Return Self.libraryName_NativeLibraryHelperWrapper
    End Method
    

    Method setLibraryName(libraryName:String)
        Self.libraryName_NativeLibraryHelperWrapper = libraryName
    End Method
End Type

Type NativeLibraryHelperWrapper_S
    Global jinst:NativeLibraryHelperWrapper_S

    Function jc:NativeLibraryHelperWrapper_S()
        If jinst = Null Then
            jinst = New NativeLibraryHelperWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


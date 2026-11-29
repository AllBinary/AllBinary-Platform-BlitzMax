' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheableInterfaceFactoryInterface Exception CacheableInterface

Type NoCacheableFactory Extends JObject Implements CacheableInterfaceFactoryInterface
    

    Method jinit_NoCacheableFactory:NoCacheableFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Throw New Exception.jinit_Exception("This Factory Does Not")
    End Method
End Type

Type NoCacheableFactory_S
    Global jinst:NoCacheableFactory_S

    Function jc:NoCacheableFactory_S()
        If jinst = Null Then
            jinst = New NoCacheableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses SoundsFactoryInterface Sound Exception

Type BaseSoundsFactory Extends JObject Implements SoundsFactoryInterface
    Field initialized_BaseSoundsFactory:Int

    Method jinit_BaseSoundsFactory:BaseSoundsFactory()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method getSoundInterfaceArray:Sound[]()
        Return New Sound[0]
    End Method
    

    Method setInitialized(initialized:Int)
        Self.initialized_BaseSoundsFactory = initialized
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_BaseSoundsFactory
    End Method
End Type

Type BaseSoundsFactory_S
    Global jinst:BaseSoundsFactory_S

    Function jc:BaseSoundsFactory_S()
        If jinst = Null Then
            jinst = New BaseSoundsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


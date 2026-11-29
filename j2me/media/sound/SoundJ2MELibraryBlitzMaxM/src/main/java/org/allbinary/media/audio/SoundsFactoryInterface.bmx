' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Sound Exception

Interface SoundsFactoryInterface
    Method init()
    Method getSoundInterfaceArray:Sound[]()
    Method setInitialized(initialized:Int)
    Method isInitialized:Int()
End Interface

Type SoundsFactoryInterface_S
    Global jinst:SoundsFactoryInterface_S

    Function jc:SoundsFactoryInterface_S()
        If jinst = Null Then
            jinst = New SoundsFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


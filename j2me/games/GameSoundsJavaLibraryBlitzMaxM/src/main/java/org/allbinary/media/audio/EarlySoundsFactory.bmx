' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses BaseSoundsFactory Sound SelectSound ErrorSound Exception

Type EarlySoundsFactory Extends BaseSoundsFactory

    Method jinit_EarlySoundsFactory:EarlySoundsFactory()
        Self.jinit_BaseSoundsFactory()
        Return Self
    End Method
    

    Method getSoundInterfaceArray:Sound[]()
        Local soundInterfaceArray:Sound[] = New Sound[2]
        Local index:Int = 0
        JR.asetO(soundInterfaceArray, JR.postAddI(index, 1), SelectSound_S.getInstance())
        JR.asetO(soundInterfaceArray, JR.postAddI(index, 1), ErrorSound_S.getInstance())
        Return soundInterfaceArray
    End Method
End Type

Type EarlySoundsFactory_S
    Global jinst:EarlySoundsFactory_S
    Field instance:EarlySoundsFactory

    Function jc:EarlySoundsFactory_S()
        If jinst = Null Then
            jinst = New EarlySoundsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EarlySoundsFactory.jinit_EarlySoundsFactory()
    End Method
    

    Function getInstance:EarlySoundsFactory()
        Return EarlySoundsFactory_S.jc().instance
    End Function
End Type


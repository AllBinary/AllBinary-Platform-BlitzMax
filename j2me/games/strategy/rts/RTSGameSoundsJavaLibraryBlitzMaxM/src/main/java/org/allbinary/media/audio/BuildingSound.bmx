' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type BuildingSound Extends CompositeSound
    

    Method jinit_BuildingSound:BuildingSound()
        Self.jinit_CompositeSound("resource:/wav/building.wav")
        Return Self
    End Method
End Type

Type BuildingSound_S
    Global jinst:BuildingSound_S
    Field soundInterface:Sound

    Function jc:BuildingSound_S()
        If jinst = Null Then
            jinst = New BuildingSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New BuildingSound.jinit_BuildingSound()
    End Method
    

    Function getInstance:Sound()
        Return BuildingSound_S.jc().soundInterface
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type SelectBuildingSound Extends CompositeSound
    

    Method jinit_SelectBuildingSound:SelectBuildingSound()
        Self.jinit_CompositeSound("resource:/wav/select_building.wav")
        Return Self
    End Method
End Type

Type SelectBuildingSound_S
    Global jinst:SelectBuildingSound_S
    Field soundInterface:Sound

    Function jc:SelectBuildingSound_S()
        If jinst = Null Then
            jinst = New SelectBuildingSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New SelectBuildingSound.jinit_SelectBuildingSound()
    End Method
    

    Function getInstance:Sound()
        Return SelectBuildingSound_S.jc().soundInterface
    End Function
End Type


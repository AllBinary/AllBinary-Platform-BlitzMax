' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Sound PlayerComposite AllBinaryMediaManager Exception

Type CompositeSound Extends Sound
    

    Method jinit_CompositeSound:CompositeSound(resource:String)
        Self.jinit_Sound(resource)
        Return Self
    End Method
    

    Method init()
        Self.setPlayerP(New PlayerComposite.jinit_PlayerComposite(AllBinaryMediaManager_S.createPlayer(Self.getResource()), 570))
    End Method
End Type

Type CompositeSound_S
    Global jinst:CompositeSound_S

    Function jc:CompositeSound_S()
        If jinst = Null Then
            jinst = New CompositeSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


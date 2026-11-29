' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Processor PlayerGameInputCompositeInterface Exception

Type FormPlayerGameInputProcessor Extends Processor
    Field playerGameInputCompositeInterface_FormPlayerGameInputProcessor_t:PlayerGameInputCompositeInterface
    

    Method jinit_FormPlayerGameInputProcessor:FormPlayerGameInputProcessor(playerGameInputCompositeInterface_l:PlayerGameInputCompositeInterface)
        Self.jinit_Processor()
        Self.playerGameInputCompositeInterface_FormPlayerGameInputProcessor_t = playerGameInputCompositeInterface_l
        Return Self
    End Method
    

    Method process()
        Self.playerGameInputCompositeInterface_FormPlayerGameInputProcessor_t.getPlayerGameInput().update()
    End Method
End Type

Type FormPlayerGameInputProcessor_S
    Global jinst:FormPlayerGameInputProcessor_S

    Function jc:FormPlayerGameInputProcessor_S()
        If jinst = Null Then
            jinst = New FormPlayerGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


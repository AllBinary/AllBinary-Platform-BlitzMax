' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses TickableInterface AllBinaryLayerManager Exception

Type NullTickable Extends JObject Implements TickableInterface
    Field NAME_NullTickable:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullTickable()
        Self.NAME_NullTickable = "NulLTickable"
    End Method

    Method jinit_NullTickable:NullTickable()
        Self.jfields_NullTickable()
        Return Self
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
    

    Method getName:String()
        Return Self.NAME_NullTickable
    End Method
End Type

Type NullTickable_S
    Global jinst:NullTickable_S
    Field SINGLETON:NullTickable

    Function jc:NullTickable_S()
        If jinst = Null Then
            jinst = New NullTickable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NullTickable.jinit_NullTickable()
    End Method
    

    Function getInstance:NullTickable()
        Return NullTickable_S.jc().SINGLETON
    End Function
End Type


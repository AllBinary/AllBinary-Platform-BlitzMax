' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses AllBinaryEventObject

Type GameFeatureEvent Extends AllBinaryEventObject
    Field whatChanged_GameFeatureEvent:String
    

    Method jinit_GameFeatureEvent:GameFeatureEvent(anyType:Object, whatChanged:String)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.whatChanged_GameFeatureEvent = whatChanged
        Return Self
    End Method
    

    Method getWhatChanged:String()
        Return Self.whatChanged_GameFeatureEvent
    End Method
    

    Method getGameOption:Object()
        Return Self.getSource()
    End Method
End Type

Type GameFeatureEvent_S
    Global jinst:GameFeatureEvent_S

    Function jc:GameFeatureEvent_S()
        If jinst = Null Then
            jinst = New GameFeatureEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


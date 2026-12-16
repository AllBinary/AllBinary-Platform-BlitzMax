' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses BaseChangedGameFeatureListener GameConfiguration

Type ChangedGameFeatureListener Extends BaseChangedGameFeatureListener

    Method jinit_ChangedGameFeatureListener:ChangedGameFeatureListener()
        Self.jinit_BaseChangedGameFeatureListener()
        Return Self
    End Method
    

    Method isChangedGameConfiguration:Int(gameConfiguration_l:GameConfiguration)
        Return Self.list_t.contains(gameConfiguration_l)
    End Method
End Type

Type ChangedGameFeatureListener_S
    Global jinst:ChangedGameFeatureListener_S
    Field gameFeatureListener:ChangedGameFeatureListener

    Function jc:ChangedGameFeatureListener_S()
        If jinst = Null Then
            jinst = New ChangedGameFeatureListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameFeatureListener = New ChangedGameFeatureListener.jinit_ChangedGameFeatureListener()
    End Method
    

    Function getInstance:ChangedGameFeatureListener()
        Return ChangedGameFeatureListener_S.jc().gameFeatureListener
    End Function
End Type


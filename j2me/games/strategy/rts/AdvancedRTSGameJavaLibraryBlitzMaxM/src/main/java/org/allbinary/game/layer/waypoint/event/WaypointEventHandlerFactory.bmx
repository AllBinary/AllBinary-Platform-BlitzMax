' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint.event
' juses WaypointEventHandler Group

Type WaypointEventHandlerFactory Extends JObject

    Method jinit_WaypointEventHandlerFactory:WaypointEventHandlerFactory()
        Return Self
    End Method
End Type

Type WaypointEventHandlerFactory_S
    Global jinst:WaypointEventHandlerFactory_S
    Field eventHandlerArray:WaypointEventHandler[]

    Function jc:WaypointEventHandlerFactory_S()
        If jinst = Null Then
            jinst = New WaypointEventHandlerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandlerArray = [WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler()), WaypointEventHandler(New WaypointEventHandler.jinit_WaypointEventHandler())]
    End Method
    

    Function getInstance:WaypointEventHandler(groupInterface:Group)
        Local groupId:Int = groupInterface.getGroupId()
        Return WaypointEventHandlerFactory_S.jc().eventHandlerArray[groupId]
    End Function
    

    Function removeAll()
        If 1 Then
            Local index:Int = WaypointEventHandlerFactory_S.jc().eventHandlerArray.Length - 1
            #jl1
            While index >= 0
            WaypointEventHandlerFactory_S.jc().eventHandlerArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Function
End Type


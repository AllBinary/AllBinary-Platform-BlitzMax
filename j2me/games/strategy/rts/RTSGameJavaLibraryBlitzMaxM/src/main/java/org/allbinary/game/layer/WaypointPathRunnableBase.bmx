' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RunnableInterface PriorityRunnable LayerDistanceUtil NullPathFindingLayer PathFindingLayerInterface JInteger Thread Exception AllBinaryLayer

Type WaypointPathRunnableBase Extends JObject Implements RunnableInterface, PriorityRunnable
    Field layerDistanceUtil_WaypointPathRunnableBase_t:LayerDistanceUtil
    Field pathFindingLayer:PathFindingLayerInterface
    Field targetPathFindingLayer:PathFindingLayerInterface
    Field priorityP:Int
    Field runningP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointPathRunnableBase()
        Self.layerDistanceUtil_WaypointPathRunnableBase_t = LayerDistanceUtil_S.getInstance()
        Self.pathFindingLayer = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
        Self.targetPathFindingLayer = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
        Self.priorityP = JInteger_S.jc().MAX_VALUE
    End Method

    Method jinit_WaypointPathRunnableBase:WaypointPathRunnableBase()
        Self.jfields_WaypointPathRunnableBase()
        Return Self
    End Method
    

    Method isRunning:Int()
        Return Self.runningP
    End Method
    

    Method setRunning(isRunning:Int)
        Self.runningP = isRunning
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method setTargetLayer(waypointLayer:PathFindingLayerInterface)
        Self.targetPathFindingLayer = waypointLayer
        Self.setPriority()
    End Method
    

    Method setPriority()
        Local pathFindingLayer:AllBinaryLayer = AllBinaryLayer(Self.pathFindingLayer)
        Local targetLayer:AllBinaryLayer = AllBinaryLayer(Self.targetPathFindingLayer)
        If targetLayer <> Null Then
            Local distance:Int = Self.layerDistanceUtil_WaypointPathRunnableBase_t.getDistance(targetLayer, pathFindingLayer)
            Local distanceCategory:Int = distance / 70
            Self.priorityP = distanceCategory
        End If
    End Method
    

    Method getTargetLayer:PathFindingLayerInterface()
        Return Self.targetPathFindingLayer
    End Method
    

    Method setUnitLayer(unitLayer:PathFindingLayerInterface)
        Self.pathFindingLayer = unitLayer
    End Method
    

    Method getPriority:Int()
        Return Self.priorityP
    End Method
    

    Method isDone:Int()
        Return True
    End Method
    

    Method run()
    End Method
    

    Method reset()
    End Method
End Type

Type WaypointPathRunnableBase_S
    Global jinst:WaypointPathRunnableBase_S

    Function jc:WaypointPathRunnableBase_S()
        If jinst = Null Then
            jinst = New WaypointPathRunnableBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


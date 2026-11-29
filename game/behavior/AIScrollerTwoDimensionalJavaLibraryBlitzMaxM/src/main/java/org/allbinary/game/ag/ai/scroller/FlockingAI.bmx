' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasicAI BasePatrolAI JInteger ABHashtable AllBinaryLayer GameInput Exception GroupLayerManagerListener BasicGroupFactory BasicArrayList WeaponLayer Canvas AllBinaryLayerManager MathUtil

Type FlockingAI Extends BasicAI
    Field allowedDistance_FlockingAI:Int
    

    Method jinit_FlockingAI:FlockingAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Local allowedDistance:JInteger = JInteger(hashtable.get(BasePatrolAI_S.jc().MAX_DISTANCE))
        Self.allowedDistance_FlockingAI = allowedDistance.intValue()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local maxDistance:Int = 0
        Local farAllbinaryLayer:AllBinaryLayer = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        Local groupLayerManagerListener_l:GroupLayerManagerListener = GroupLayerManagerListener_S.getInstance()
        Local list:BasicArrayList = groupLayerManagerListener_l.getList(BasicGroupFactory_S.getInstance().ENEMY)
        Local size:Int = list.size()
        Local allBinaryLayer_l:AllBinaryLayer
        Local ownerLayerInterface:AllBinaryLayer
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            allBinaryLayer_l = AllBinaryLayer(list.get(index))
            If allBinaryLayer_l.getType() <> WeaponLayer_S.getStaticType() Then
                Local distance:Int = Self.getXYDistance(allBinaryLayer_l)
                If distance > maxDistance Then
                    maxDistance = distance
                    farAllbinaryLayer = allBinaryLayer_l
                    If distance > Self.allowedDistance_FlockingAI Then
                        Exit jl1
                    End If
                End If
            End If
                index :+ 1
            Wend
        End If
        If maxDistance > Self.allowedDistance_FlockingAI Then
            If farAllbinaryLayer <> AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER Then
                ownerLayerInterface = Self.getOwnerLayerInterface()
                If farAllbinaryLayer.getXP() < ownerLayerInterface.getXP() Then
                    Self.processKeyAI(Canvas_S.jc().LEFT)
                ElseIf farAllbinaryLayer.getXP() > ownerLayerInterface.getXP() Then
                    Self.processKeyAI(Canvas_S.jc().RIGHT)
                ElseIf farAllbinaryLayer.getYP() > ownerLayerInterface.getYP() Then
                    Self.processKeyAI(Canvas_S.jc().UP)
                ElseIf farAllbinaryLayer.getYP() < ownerLayerInterface.getYP() Then
                    Self.processKeyAI(Canvas_S.jc().DOWN)
                End If
            End If
        End If
    End Method
    

    Method getXYDistance:Int(allBinaryLayer_l:AllBinaryLayer)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local xTotalDistance:Int = (allBinaryLayer_l.getXP() + allBinaryLayer_l.getHalfWidth()) - (ownerLayerInterface.getXP() + ownerLayerInterface.getHalfWidth())
        Local yTotalDistance:Int = (allBinaryLayer_l.getYP() + allBinaryLayer_l.getHalfHeight()) - (ownerLayerInterface.getYP() + ownerLayerInterface.getHalfHeight())
        Local mathUtil_l:MathUtil = MathUtil_S.getInstance()
        Local totalDistance:Int = mathUtil_l.abs(xTotalDistance) + mathUtil_l.abs(yTotalDistance)
        Return totalDistance
    End Method
End Type

Type FlockingAI_S
    Global jinst:FlockingAI_S

    Function jc:FlockingAI_S()
        If jinst = Null Then
            jinst = New FlockingAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


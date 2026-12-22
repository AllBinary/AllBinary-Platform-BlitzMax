' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryGameLayer CollidableInterfaceCompositeInterface NullUtil StringUtil RectangleFactory ViewPositionBase CollidableNeverCollideBehaviorFactory CollidableBaseBehavior Rectangle CollidableBaseBehaviorFactory ForcedLogUtil ArtificialIntelligence ArtificialIntelligenceInterface CommonSeps StringMaker

Type CollidableCompositeLayer Extends AllBinaryGameLayer Implements CollidableInterfaceCompositeInterface
    Field collidableInferface_CollidableCompositeLayer:CollidableBaseBehavior

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableCompositeLayer()
        Self.collidableInferface_CollidableCompositeLayer = CollidableNeverCollideBehaviorFactory_S.getInstance().createBehavior()
    End Method
    

    Method jinit_CollidableCompositeLayer:CollidableCompositeLayer(name:String, layerInfo:Rectangle, viewPosition:ViewPositionBase, collidableBaseBehaviorFactory_l:CollidableBaseBehaviorFactory)
        Self.jinit_AllBinaryGameLayer(name, layerInfo, viewPosition)
        Self.jfields_CollidableCompositeLayer()
        If Object(collidableBaseBehaviorFactory_l) <> Object(CollidableNeverCollideBehaviorFactory_S.getInstance()) Then
            Self.setCollidableInferface(collidableBaseBehaviorFactory_l.createBehavior())
        End If
        Return Self
    End Method
    

    Method getArtificialIntelligenceInterface:ArtificialIntelligenceInterface()
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
        Return ArtificialIntelligence_S.getInstance()
    End Method
    

    Method getCollidableInferface:CollidableBaseBehavior()
        Return Self.collidableInferface_CollidableCompositeLayer
    End Method
    

    Method setCollidableInferface(collidableInferface:CollidableBaseBehavior)
        Self.collidableInferface_CollidableCompositeLayer = collidableInferface
    End Method
    

    Method implmentsCollidableInterface:Int()
        Return True
    End Method
    

    Method toStringAppend(stringBuffer:StringMaker)
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Super.toStringAppend(stringBuffer)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.getCollidableInferface().toString())
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Self.toStringAppend(stringBuffer)
        Return stringBuffer.toString()
    End Method
End Type

Type CollidableCompositeLayer_S
    Global jinst:CollidableCompositeLayer_S
    Field NULL_COLLIDABLE_COMPOSITE_LAYER:Object

    Function jc:CollidableCompositeLayer_S()
        If jinst = Null Then
            jinst = New CollidableCompositeLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:CollidableCompositeLayer()
        If CollidableCompositeLayer_S.jc().NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN70509:String = StringUtil_S.getInstance().EMPTY_STRING; CollidableCompositeLayer_S.jc().NULL_COLLIDABLE_COMPOSITE_LAYER = New CollidableCompositeLayer.jinit_CollidableCompositeLayer(jhaN70509, RectangleFactory_S.jc().SINGLETON, ViewPositionBase_S.jc().NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory_S.getInstance())
        End If
        Return CollidableCompositeLayer(CollidableCompositeLayer_S.jc().NULL_COLLIDABLE_COMPOSITE_LAYER)
    End Function
End Type


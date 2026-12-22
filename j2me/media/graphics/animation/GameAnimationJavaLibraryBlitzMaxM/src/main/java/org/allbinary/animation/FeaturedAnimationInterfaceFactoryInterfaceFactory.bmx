' Generated Code Do Not Modify
' package org.allbinary.animation
' juses FeaturedResourceFactory Rectangle Exception PointFactory BasicArrayList GameConfigurationCentral FeatureResourceAnimationInterfaceFactoryInterface RectangleFactory StringMaker ProceduralAnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface BasicArrayListD BasicAnimationInterfaceFactoryInterface NullAnimationFactory CommonSeps StringUtil

Type FeaturedAnimationInterfaceFactoryInterfaceFactory Extends FeaturedResourceFactory
    

    Method jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory:FeaturedAnimationInterfaceFactoryInterfaceFactory()
        Self.jinit_FeaturedResourceFactory()
        Return Self
    End Method
    

    Method getRectangle:Rectangle(resource:String)
        Return Self.getRectangleXY(resource, 0, 0)
    End Method
    

    Method getRectangleXY:Rectangle(resource:String, x:Int, y:Int)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local list:BasicArrayList = Self.getList()
        Local scale:Int = GameConfigurationCentral_S.getInstance().SCALE.getValue().intValue()
        Local size:Int = Self.getList().size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local featureInterface:FeatureResourceAnimationInterfaceFactoryInterface = FeatureResourceAnimationInterfaceFactoryInterface(list.objectArray[index])
            If featureInterface.isFeature() Then
                Local rectangle_l:Rectangle = Rectangle(featureInterface.getRectangle(resource))
                If rectangle_l <> RectangleFactory_S.jc().SINGLETON Then
                    Local jhaN69422:GPoint = pointFactory_l.createXY(x, y); Local jhaN69457:Int = ((rectangle_l.getWidth() * scale) Sar 1); Return New Rectangle.jinit_Rectangle(jhaN69422, jhaN69457, ((rectangle_l.getHeight() * scale) Sar 1))
                End If
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("No rectangle available for current feature selection or Resource: ").append(resource).toString())
    End Method
    

    Method getProcedural:ProceduralAnimationInterfaceFactoryInterface(resource:String)
        Return ProceduralAnimationInterfaceFactoryInterface(Self.getBasicAnimationInterfaceFactoryInstance(resource))
    End Method
    

    Method get:AnimationInterfaceFactoryInterface(resource:String)
        Return AnimationInterfaceFactoryInterface(Self.getBasicAnimationInterfaceFactoryInstance(resource))
    End Method
    

    Method getBasicAnimationInterfaceFactoryInstance:BasicAnimationInterfaceFactoryInterface(resource:String)
        Local list:BasicArrayList = Self.getList()
        Local resourceTypeAvailableList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = Self.getList().size()
        Local featureInterface:FeatureResourceAnimationInterfaceFactoryInterface
        Local animationInterfaceFactoryInterface_l:BasicAnimationInterfaceFactoryInterface
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            featureInterface = FeatureResourceAnimationInterfaceFactoryInterface(list.objectArray[index])
            If featureInterface.isFeature() Then
                resourceTypeAvailableList.add(featureInterface)
                animationInterfaceFactoryInterface_l = BasicAnimationInterfaceFactoryInterface(featureInterface.getBasicAnimationInterfaceFactoryInstance(resource))
                If Object(animationInterfaceFactoryInterface_l) <> Object(NullAnimationFactory_S.jc().NULL_NOT_FOR_USE_ANIMATION_FACTORY) Then
                    Return animationInterfaceFactoryInterface_l
                End If
            End If
                index :+ 1
            Wend
        End If
        If resourceTypeAvailableList.size() > 0 Then
            Local NO_ANIMATION_AVAILABLE_FROM:String = "No animation available from: "
            Local FOR_FACTORIES:String = " factories: "
            Local FOR_RESOURCE:String = " for Resource: "
            Local HAS_KEY:String = " has: "
            Local RESOURCES_LABEL:String = " resources "
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(NO_ANIMATION_AVAILABLE_FROM)
            stringBuffer.appendint(resourceTypeAvailableList.size())
            stringBuffer.append(CommonSeps_S.getInstance().FORWARD_SLASH)
            stringBuffer.appendint(size)
            stringBuffer.append(FOR_FACTORIES)
            Local size2:Int = resourceTypeAvailableList.size()
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < size2
                stringBuffer.append(resourceTypeAvailableList.get(index).toString())
                stringBuffer.append(CommonSeps_S.getInstance().COMMA_SEP)
                    index :+ 1
                Wend
            End If
            stringBuffer.append(FOR_RESOURCE)
            stringBuffer.append(resource)
            If 1 Then
                Local index:Int = 0
                #jl5
                While index < size
                stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
                featureInterface = FeatureResourceAnimationInterfaceFactoryInterface(list.objectArray[index])
                If featureInterface.isFeature() Then
                    stringBuffer.append(StringUtil_S.getInstance().toString(featureInterface))
                    stringBuffer.append(HAS_KEY)
                    stringBuffer.appendint(featureInterface.getHashtable().size())
                    stringBuffer.append(RESOURCES_LABEL)
                End If
                    index :+ 1
                Wend
            End If
            Throw New Exception.jinit_Exception(stringBuffer.toString())
        Else
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                featureInterface = FeatureResourceAnimationInterfaceFactoryInterface(list.objectArray[index])
                stringBuffer.append(featureInterface.toString())
                stringBuffer.append(CommonSeps_S.getInstance().SPACE)
                    index :+ 1
                Wend
            End If
            Local result:String = stringBuffer.toString()
            stringBuffer.delete_(0, stringBuffer.length())
            Throw New Exception.jinit_Exception(stringBuffer.append("No feature resource type available for Resource: ").append(resource).append(" Resource Factories Available: ").append(result).toString())
        End If
        Return Null
    End Method
End Type

Type FeaturedAnimationInterfaceFactoryInterfaceFactory_S
    Global jinst:FeaturedAnimationInterfaceFactoryInterfaceFactory_S
    Field INSTANCE:FeaturedAnimationInterfaceFactoryInterfaceFactory

    Function jc:FeaturedAnimationInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New FeaturedAnimationInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INSTANCE = New FeaturedAnimationInterfaceFactoryInterfaceFactory.jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory()
    End Method
    

    Function getInstance:FeaturedAnimationInterfaceFactoryInterfaceFactory()
        Return FeaturedAnimationInterfaceFactoryInterfaceFactory_S.jc().INSTANCE
    End Function
End Type


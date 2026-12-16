' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses LogUtil BasicArrayListD BasicArrayList CommonStrings GameFeatureControlledInterface StringMaker ResourceLoadingLevelFactory CommonSeps Features GraphicsFeatureFactory Exception CommonLabels StringUtil

Type FeaturedResourceFactory Extends JObject
    Field logUtil_t:LogUtil
    Field list_FeaturedResourceFactory_t:BasicArrayList
    Field commonStrings_FeaturedResourceFactory_t:CommonStrings
    Field ANIMATION_FEATURES_FeaturedResourceFactory:String
    Field IMAGE_LABEL_FeaturedResourceFactory:String
    Field IMAGE_GRAPHICS_ARRAY_FeaturedResourceFactory:String
    Field IMAGE_GRAPHICS_ROTATION_FeaturedResourceFactory:String
    Field SPRITE_QUARTER_FeaturedResourceFactory:String
    Field SPRITE_FULL_FeaturedResourceFactory:String
    Field IS_LOADING_LEVEL_LABEL_FeaturedResourceFactory:String
    Field IS_FEATURE_FeaturedResourceFactory:String
    Field GAME_FEATURE_CONTROLLED_FeaturedResourceFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FeaturedResourceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_FeaturedResourceFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.commonStrings_FeaturedResourceFactory_t = CommonStrings_S.getInstance()
        Self.ANIMATION_FEATURES_FeaturedResourceFactory = "Animation Features: Vector: "
        Self.IMAGE_LABEL_FeaturedResourceFactory = " Image: "
        Self.IMAGE_GRAPHICS_ARRAY_FeaturedResourceFactory = "Image Array: "
        Self.IMAGE_GRAPHICS_ROTATION_FeaturedResourceFactory = "Image Rotate: "
        Self.SPRITE_QUARTER_FeaturedResourceFactory = " Sprite Quarter: "
        Self.SPRITE_FULL_FeaturedResourceFactory = " Sprite Full: "
        Self.IS_LOADING_LEVEL_LABEL_FeaturedResourceFactory = " isLoadingLevel "
        Self.IS_FEATURE_FeaturedResourceFactory = " isFeature: "
        Self.GAME_FEATURE_CONTROLLED_FeaturedResourceFactory = "GameFeatureControlledInterface: "
    End Method
    

    Method jinit_FeaturedResourceFactory:FeaturedResourceFactory()
        Self.jfields_FeaturedResourceFactory()
        Return Self
    End Method
    

    Method init(level:Int)
        Local size:Int = Self.list_FeaturedResourceFactory_t.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local featureInterface:GameFeatureControlledInterface = GameFeatureControlledInterface(Self.list_FeaturedResourceFactory_t.objectArray[index])
            Local isLoadingLevel:Int = featureInterface.isLoadingLevel(level)
            Local isFeature:Int = featureInterface.isFeature()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.GAME_FEATURE_CONTROLLED_FeaturedResourceFactory).append(featureInterface.toString()).append(Self.IS_LOADING_LEVEL_LABEL_FeaturedResourceFactory).append(ResourceLoadingLevelFactory_S.getInstance().getLevelString(level)).append(CommonSeps_S.getInstance().COLON_SEP).appendboolean(isLoadingLevel).append(Self.IS_FEATURE_FeaturedResourceFactory).appendboolean(isFeature).toString(), Self, Self.commonStrings_FeaturedResourceFactory_t.INIT)
            If isLoadingLevel And isFeature Then
                featureInterface.init(level)
            End If
                index :+ 1
            Wend
        End If
        Local features_l:Features = Features_S.getInstance()
        Local graphicsFeatureFactory_l:GraphicsFeatureFactory = GraphicsFeatureFactory_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.ANIMATION_FEATURES_FeaturedResourceFactory)
        stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.VECTOR_GRAPHICS))
        stringBuffer.append(Self.IMAGE_LABEL_FeaturedResourceFactory)
        stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.IMAGE_GRAPHICS))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_FeaturedResourceFactory_t.INIT)
        If features_l.isFeature(graphicsFeatureFactory_l.IMAGE_GRAPHICS) Then
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(Self.IMAGE_GRAPHICS_ARRAY_FeaturedResourceFactory)
            stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.IMAGE_TO_ARRAY_GRAPHICS))
            stringBuffer.append(Self.IMAGE_GRAPHICS_ROTATION_FeaturedResourceFactory)
            stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.IMAGE_TO_ARRAY_GRAPHICS))
            stringBuffer.append(Self.SPRITE_QUARTER_FeaturedResourceFactory)
            stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.SPRITE_QUARTER_ROTATION_GRAPHICS))
            stringBuffer.append(Self.SPRITE_FULL_FeaturedResourceFactory)
            stringBuffer.appendboolean(features_l.isFeature(graphicsFeatureFactory_l.SPRITE_FULL_GRAPHICS))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_FeaturedResourceFactory_t.INIT)
        End If
    End Method
    

    Method clear()
        Self.list_FeaturedResourceFactory_t.clear()
    End Method
    

    Method add(featureInterface:GameFeatureControlledInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(StringUtil_S.getInstance().toString(featureInterface)).toString(), Self, Self.commonStrings_FeaturedResourceFactory_t.ADD)
        Self.list_FeaturedResourceFactory_t.add(featureInterface)
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_FeaturedResourceFactory_t
    End Method
End Type

Type FeaturedResourceFactory_S
    Global jinst:FeaturedResourceFactory_S

    Function jc:FeaturedResourceFactory_S()
        If jinst = Null Then
            jinst = New FeaturedResourceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


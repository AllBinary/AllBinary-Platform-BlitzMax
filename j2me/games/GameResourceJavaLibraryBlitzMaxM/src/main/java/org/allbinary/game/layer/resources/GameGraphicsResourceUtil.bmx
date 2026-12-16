' Generated Code Do Not Modify
' package org.allbinary.game.layer.resources
' juses NullUtil LogUtil StringUtil CommonStrings Exception GraphicsFeatureFactory GraphicsFeature Features StringMaker OpenGLFeatureUtil CanvasStrings

Type GameGraphicsResourceUtil Extends JObject
    Field logUtil_t:LogUtil
    Field SPRITE:String
    Field QUARTER:String
    Field name_GameGraphicsResourceUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameGraphicsResourceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.SPRITE = "_sprite"
        Self.QUARTER = "_quarter"
        Self.name_GameGraphicsResourceUtil = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_GameGraphicsResourceUtil:GameGraphicsResourceUtil()
        Self.jfields_GameGraphicsResourceUtil()
        Try
            Self.name_GameGraphicsResourceUtil = Self.getString()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method getString:String()
        Local graphicsFeatureFactory_l:GraphicsFeatureFactory = GraphicsFeatureFactory_S.getInstance()
        Local graphicsFeature_l:GraphicsFeature = graphicsFeatureFactory_l.NONE
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(graphicsFeatureFactory_l.IMAGE_TO_ARRAY_GRAPHICS) Then
            graphicsFeature_l = graphicsFeatureFactory_l.IMAGE_TO_ARRAY_GRAPHICS
        ElseIf features_l.isFeature(graphicsFeatureFactory_l.SPRITE_FULL_GRAPHICS) Then
            graphicsFeature_l = graphicsFeatureFactory_l.SPRITE_FULL_GRAPHICS
        ElseIf features_l.isFeature(graphicsFeatureFactory_l.SPRITE_QUARTER_ROTATION_GRAPHICS) Then
            graphicsFeature_l = graphicsFeatureFactory_l.SPRITE_QUARTER_ROTATION_GRAPHICS
        ElseIf features_l.isFeature(graphicsFeatureFactory_l.IMAGE_ROTATION_ON_THE_FLY) Then
            graphicsFeature_l = graphicsFeatureFactory_l.IMAGE_ROTATION_ON_THE_FLY
        End If
        Return Self.getStringForFeature(graphicsFeature_l)
    End Method
    

    Method getStringForFeature:String(graphicsFeature_l:GraphicsFeature)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local graphicsFeatureFactory_l:GraphicsFeatureFactory = GraphicsFeatureFactory_S.getInstance()
        stringBuffer.delete_(0, stringBuffer.length())
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(graphicsFeatureFactory_l.VECTOR_GRAPHICS) Then
        ElseIf features_l.isFeature(graphicsFeatureFactory_l.IMAGE_GRAPHICS) Then
            If (graphicsFeature_l = graphicsFeatureFactory_l.IMAGE_TO_ARRAY_GRAPHICS) Or (graphicsFeature_l = graphicsFeatureFactory_l.IMAGE_ROTATION_ON_THE_FLY) Then
            ElseIf graphicsFeature_l = graphicsFeatureFactory_l.SPRITE_FULL_GRAPHICS Then
                stringBuffer.append(Self.SPRITE)
            ElseIf graphicsFeature_l = graphicsFeatureFactory_l.SPRITE_QUARTER_ROTATION_GRAPHICS Then
                stringBuffer.append(Self.QUARTER)
                stringBuffer.append(Self.SPRITE)
            Else
                Throw New Exception.jinit_Exception("None/Unknown Sub Image Resource Type Specified")
            End If
        ElseIf OpenGLFeatureUtil_S.getInstance().isAnyThreed() Then
            stringBuffer.append(CanvasStrings_S.getInstance().OBJ_MODEL)
        Else
            Throw New Exception.jinit_Exception("None/Unknown Main Image Resource Type Specified")
        End If
        Return stringBuffer.toString()
    End Method
    

    Method getName:String()
        Return Self.name_GameGraphicsResourceUtil
    End Method
End Type

Type GameGraphicsResourceUtil_S
    Global jinst:GameGraphicsResourceUtil_S
    Field instance:Object

    Function jc:GameGraphicsResourceUtil_S()
        If jinst = Null Then
            jinst = New GameGraphicsResourceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameGraphicsResourceUtil()
        If GameGraphicsResourceUtil_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameGraphicsResourceUtil_S.jc().instance = New GameGraphicsResourceUtil.jinit_GameGraphicsResourceUtil()
        End If
        Return GameGraphicsResourceUtil(GameGraphicsResourceUtil_S.jc().instance)
    End Function
End Type


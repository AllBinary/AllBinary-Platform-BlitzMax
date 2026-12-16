' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses LogUtil CommonLabels CommonSeps CommonStrings BaseScalable AndroidUtil StringMaker OperatingSystemFactory GenericOperatingSystem SWTJOGLProcessor DisplayChangeEvent BasicArrayListD BasicArrayList PreLogUtil Exception DisplayChangeEventHandler LastDisplayChangeEventHandler Features OpenGLFeatureFactory Displayable ScalableListener

Type DisplayInfoSingleton Extends JObject
    Field logUtil_t:LogUtil
    Field commonLabels_DisplayInfoSingleton_t:CommonLabels
    Field commonSeps_DisplayInfoSingleton_t:CommonSeps
    Field commonStrings_DisplayInfoSingleton_t:CommonStrings
    Field ORIENTATION:String
    Field ADJUSTING_FOR_SCALING_IN_PORTRAIT:String
    Field ADJUSTING_FOR_SCALING_IN_LANDSCAPE:String
    Field last_DisplayInfoSingleton_u0:Int[]
    Field lastHalf_DisplayInfoSingleton:Int[]
    Field full_DisplayInfoSingleton_u0:Int[]
    Field top_DisplayInfoSingleton:Int
    Field left_DisplayInfoSingleton:Int
    Field xOffset_DisplayInfoSingleton:Int
    Field yOffset_DisplayInfoSingleton:Int
    Field scaleLargestTo_DisplayInfoSingleton:Float
    Field WIDTH:Int
    Field HEIGHT:Int
    Field CUSTOM_WIDTH:Int
    Field CUSTOM_HEIGHT:Int
    Field scalableListener_DisplayInfoSingleton:BaseScalable
    Field displayRatio_DisplayInfoSingleton:Float
    Field ratio_DisplayInfoSingleton:Float
    Field SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton:String
    Field FULL_WIDTH_DisplayInfoSingleton:String
    Field FULL_HEIGHT_DisplayInfoSingleton:String
    Field LAST_WIDTH_DisplayInfoSingleton:String
    Field LAST_HEIGHT_DisplayInfoSingleton:String
    Field PORTRAIT_DisplayInfoSingleton:String
    Field LANDSCAPE_DisplayInfoSingleton:String
    Field displayChangeEvent_t:DisplayChangeEvent
    Field FIRE_METHOD_NAME_DisplayInfoSingleton:String
    Field REASON_DisplayInfoSingleton:String
    Field UPDATE_FROM_ORIENTATION_CHANGE_DisplayInfoSingleton:String
    Field list_DisplayInfoSingleton_t:BasicArrayList
    Field DISPLAY_INFO_DisplayInfoSingleton:String
    Field FULL_DisplayInfoSingleton_u4:String
    Field LAST_DisplayInfoSingleton_u4:String
    Field LAST_HALF_DisplayInfoSingleton:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DisplayInfoSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonLabels_DisplayInfoSingleton_t = CommonLabels_S.getInstance()
        Self.commonSeps_DisplayInfoSingleton_t = CommonSeps_S.getInstance()
        Self.commonStrings_DisplayInfoSingleton_t = CommonStrings_S.getInstance()
        Self.ORIENTATION = "ORIENTATION"
        Self.ADJUSTING_FOR_SCALING_IN_PORTRAIT = "Adjusting for Scaling in portrait display ratio: "
        Self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = "Adjusting for Scaling in landscape display ratio: "
        Self.last_DisplayInfoSingleton_u0 = New Int[4]
        Self.lastHalf_DisplayInfoSingleton = New Int[4]
        Self.full_DisplayInfoSingleton_u0 = New Int[4]
        Self.WIDTH = 0
        Self.HEIGHT = 1
        Self.CUSTOM_WIDTH = 2
        Self.CUSTOM_HEIGHT = 3
        Self.scalableListener_DisplayInfoSingleton = New BaseScalable.jinit_BaseScalable()
        Self.ratio_DisplayInfoSingleton = 1.0:Float
        Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton = "setLastSize"
        Self.FULL_WIDTH_DisplayInfoSingleton = " FullWidth: "
        Self.FULL_HEIGHT_DisplayInfoSingleton = " FullHeight: "
        Self.LAST_WIDTH_DisplayInfoSingleton = "LastWidth: "
        Self.LAST_HEIGHT_DisplayInfoSingleton = " LastHeight: "
        Self.PORTRAIT_DisplayInfoSingleton = "Portrait"
        Self.LANDSCAPE_DisplayInfoSingleton = "Landscape"
        Self.displayChangeEvent_t = New DisplayChangeEvent.jinit_DisplayChangeEvent(Self)
        Self.FIRE_METHOD_NAME_DisplayInfoSingleton = "fire"
        Self.REASON_DisplayInfoSingleton = "reason: "
        Self.UPDATE_FROM_ORIENTATION_CHANGE_DisplayInfoSingleton = "Updating from Orientation Change "
        Self.list_DisplayInfoSingleton_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.DISPLAY_INFO_DisplayInfoSingleton = "Display Info: "
        Self.FULL_DisplayInfoSingleton_u4 = "full"
        Self.LAST_DisplayInfoSingleton_u4 = "last"
        Self.LAST_HALF_DisplayInfoSingleton = "lastHalf"
    End Method
    

    Method jinit_DisplayInfoSingleton:DisplayInfoSingleton()
        Self.jfields_DisplayInfoSingleton()
        Local size:Int = Self.last_DisplayInfoSingleton_u0.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.last_DisplayInfoSingleton_u0[index] = 0
            Self.lastHalf_DisplayInfoSingleton[index] = 0
            Self.full_DisplayInfoSingleton_u0[index] = 0
                index :+ 1
            Wend
        End If
        If AndroidUtil_S.isAndroid() Then
            Self.scaleLargestTo_DisplayInfoSingleton = 640.0:Float
        Else
            Self.scaleLargestTo_DisplayInfoSingleton = 1080.0:Float
        End If
        Return Self
    End Method
    

    Method getLastHalf:Int[]()
        Return Self.lastHalf_DisplayInfoSingleton
    End Method
    

    Method getLast:Int[]()
        Return Self.last_DisplayInfoSingleton_u0
    End Method
    

    Method getFull:Int[]()
        Return Self.full_DisplayInfoSingleton_u0
    End Method
    

    Method getScaleLargestTo:Float()
        Return Self.scaleLargestTo_DisplayInfoSingleton
    End Method
    

    Method setScaleLargestTo(scaleLargestTo:Int)
        Self.scaleLargestTo_DisplayInfoSingleton = Float(scaleLargestTo)
    End Method
    

    Method setLastSize(aLastWidth:Int, aLastHeight:Int, reason:String)
        If (Self.full_DisplayInfoSingleton_u0[Self.WIDTH] <> aLastWidth) Or (Self.full_DisplayInfoSingleton_u0[Self.HEIGHT] <> aLastHeight) Then
            Self.setLastSizeForce(aLastWidth, aLastHeight, reason)
        End If
    End Method
    

    Method setLastSizeForce(aLastWidth:Int, aLastHeight:Int, reason:String)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Self.logUtil_t.putF(stringMaker_l.append(CommonLabels_S.getInstance().START_LABEL).append(reason).toString(), Self, Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
        Local aFullWidth:Int = aLastWidth
        Local aFullHeight:Int = aLastHeight
        stringMaker_l.delete_(0, stringMaker_l.length())
        Self.logUtil_t.putF(stringMaker_l.append(Self.FULL_WIDTH_DisplayInfoSingleton).appendint(aFullWidth).append(Self.FULL_HEIGHT_DisplayInfoSingleton).appendint(aFullHeight).append(Self.toString()).toString(), Self, Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
        Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
        If operatingSystemInterface.isOverScan() Then
            aLastWidth = (aLastWidth * operatingSystemInterface.getOverScanXPercent()) / 100
            aLastHeight = (aLastHeight * operatingSystemInterface.getOverScanYPercent()) / 100
        End If
        If operatingSystemInterface.isScalable() Then
            If Self.isPortraitWH(aLastWidth, aLastHeight) Then
                If Float(aLastHeight) > Self.scaleLargestTo_DisplayInfoSingleton Then
                    Self.displayRatio_DisplayInfoSingleton = Self.scaleLargestTo_DisplayInfoSingleton / Float(aLastHeight)
                    Self.ratio_DisplayInfoSingleton = Float(aLastHeight) / Self.scaleLargestTo_DisplayInfoSingleton
                    stringMaker_l.delete_(0, stringMaker_l.length())
                    Self.logUtil_t.putF(stringMaker_l.append(Self.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(Self.displayRatio_DisplayInfoSingleton).toString(), Self, Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
                    aLastWidth = JR.d2i((Float(aLastWidth) * Self.displayRatio_DisplayInfoSingleton))
                    aLastHeight = JR.d2i((Float(aLastHeight) * Self.displayRatio_DisplayInfoSingleton))
                    Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                Else
                    Self.ratio_DisplayInfoSingleton = 1.0:Float
                    Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                End If
            Else
                If Float(aLastWidth) > Self.scaleLargestTo_DisplayInfoSingleton Then
                    Self.displayRatio_DisplayInfoSingleton = Self.scaleLargestTo_DisplayInfoSingleton / Float(aLastWidth)
                    Self.ratio_DisplayInfoSingleton = Float(aLastWidth) / Self.scaleLargestTo_DisplayInfoSingleton
                    stringMaker_l.delete_(0, stringMaker_l.length())
                    Self.logUtil_t.putF(stringMaker_l.append(Self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(Self.displayRatio_DisplayInfoSingleton).toString(), Self, Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
                    aLastWidth = JR.d2i((Float(aLastWidth) * Self.displayRatio_DisplayInfoSingleton))
                    aLastHeight = JR.d2i((Float(aLastHeight) * Self.displayRatio_DisplayInfoSingleton))
                    Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                Else
                    Self.ratio_DisplayInfoSingleton = 1.0:Float
                    Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                End If
            End If
        End If
        stringMaker_l.delete_(0, stringMaker_l.length())
        Self.logUtil_t.putF(stringMaker_l.append(Self.LAST_WIDTH_DisplayInfoSingleton).appendint(aLastWidth).append(Self.LAST_HEIGHT_DisplayInfoSingleton).appendint(aLastHeight).toString(), Self, Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
        Self.xOffset_DisplayInfoSingleton = aFullWidth - aLastWidth
        Self.yOffset_DisplayInfoSingleton = aFullHeight - aLastHeight
        Self.left_DisplayInfoSingleton = Self.scalableListener_DisplayInfoSingleton.getLeft(Self.xOffset_DisplayInfoSingleton)
        Self.top_DisplayInfoSingleton = Self.scalableListener_DisplayInfoSingleton.getTop(Self.yOffset_DisplayInfoSingleton)
        Self.full_DisplayInfoSingleton_u0[Self.WIDTH] = aFullWidth
        Self.full_DisplayInfoSingleton_u0[Self.HEIGHT] = aFullHeight
        Self.last_DisplayInfoSingleton_u0[Self.WIDTH] = aLastWidth
        Self.lastHalf_DisplayInfoSingleton[Self.WIDTH] = (Self.last_DisplayInfoSingleton_u0[Self.WIDTH] Sar 1)
        Self.last_DisplayInfoSingleton_u0[Self.HEIGHT] = aLastHeight
        Self.lastHalf_DisplayInfoSingleton[Self.HEIGHT] = (Self.last_DisplayInfoSingleton_u0[Self.HEIGHT] Sar 1)
        SWTJOGLProcessor_S.getInstance().setCustom(aLastWidth, aLastHeight, Self.ratio_DisplayInfoSingleton)
        Self.add(Self.SET_LAST_SIZE_METHOD_NAME_DisplayInfoSingleton)
    End Method
    

    Method isPortraitWH:Int(lastWidth:Int, lastHeight:Int)
        If lastHeight > lastWidth Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isPortrait:Int()
        Return Self.isPortraitWH(Self.last_DisplayInfoSingleton_u0[Self.WIDTH], Self.last_DisplayInfoSingleton_u0[Self.HEIGHT])
    End Method
    

    Method add(reason:String)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Self.logUtil_t.putF(stringMaker_l.append(Self.REASON_DisplayInfoSingleton).append(reason).toString(), Self, Self.FIRE_METHOD_NAME_DisplayInfoSingleton)
        stringMaker_l.delete_(0, stringMaker_l.length())
        Self.logUtil_t.putF(Self.toStringAppend(stringMaker_l), Self, Self.FIRE_METHOD_NAME_DisplayInfoSingleton)
        Self.list_DisplayInfoSingleton_t.add(reason)
    End Method
    

    Method process()
        Try
            If Self.list_DisplayInfoSingleton_t.size() > 0 Then
                Self.processForced()
            End If
            Self.list_DisplayInfoSingleton_t.clear()
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_DisplayInfoSingleton_t.EXCEPTION_t, Self, Self.FIRE_METHOD_NAME_DisplayInfoSingleton, e)
        End Try
    End Method
    

    Method processForced()
        Try
            Local swtJOGLProcessor_l:SWTJOGLProcessor = SWTJOGLProcessor_S.getInstance()
            swtJOGLProcessor_l.clear()
            DisplayChangeEventHandler_S.getInstance().fireEvent(Self.displayChangeEvent_t)
            LastDisplayChangeEventHandler_S.getInstance().fireEvent(Self.displayChangeEvent_t)
            swtJOGLProcessor_l.onSurfaceChanged()
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_DisplayInfoSingleton_t.EXCEPTION_t, Self, Self.FIRE_METHOD_NAME_DisplayInfoSingleton, e)
        End Try
    End Method
    

    Method update(displayable_l:Displayable, reason:String)
        Local aLastWidth:Int = displayable_l.getWidth()
        Local aLastHeight:Int = displayable_l.getHeight()
        Local aFullWidth:Int = aLastWidth
        Local aFullHeight:Int = aLastHeight
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Self.logUtil_t.putF(stringMaker_l.append(CommonLabels_S.getInstance().START_LABEL).append(reason).append(Self.LAST_WIDTH_DisplayInfoSingleton).appendint(aLastWidth).append(Self.LAST_HEIGHT_DisplayInfoSingleton).appendint(aLastHeight).append(Self.commonSeps_DisplayInfoSingleton_t.SPACE).append(Self.toString()).toString(), Self, Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
        If (aLastWidth > 0) And (aLastHeight > 0) Then
            Local features_l:Features = Features_S.getInstance()
            Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
            If ((Not features_l.isDefault(openGLFeatureFactory_l.OPENGL)) Or (Self.last_DisplayInfoSingleton_u0[Self.WIDTH] <> aLastWidth)) Or (Self.last_DisplayInfoSingleton_u0[Self.HEIGHT] <> aLastHeight) Then
                stringMaker_l.delete_(0, stringMaker_l.length())
                Self.logUtil_t.putF(stringMaker_l.append(Self.UPDATE_FROM_ORIENTATION_CHANGE_DisplayInfoSingleton).toString(), Self, Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
                Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
                If operatingSystemInterface.isOverScan() Then
                    aLastWidth = (aLastWidth * operatingSystemInterface.getOverScanXPercent()) / 100
                    aLastHeight = (aLastHeight * operatingSystemInterface.getOverScanYPercent()) / 100
                End If
                If operatingSystemInterface.isScalable() Then
                    If Self.isPortraitWH(aLastWidth, aLastHeight) Then
                        If Float(aLastHeight) > Self.scaleLargestTo_DisplayInfoSingleton Then
                            Self.displayRatio_DisplayInfoSingleton = Self.scaleLargestTo_DisplayInfoSingleton / Float(aLastHeight)
                            Self.ratio_DisplayInfoSingleton = Float(aLastHeight) / Self.scaleLargestTo_DisplayInfoSingleton
                            stringMaker_l.delete_(0, stringMaker_l.length())
                            Self.logUtil_t.putF(stringMaker_l.append(Self.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(Self.displayRatio_DisplayInfoSingleton).toString(), Self, Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
                            aLastWidth = JR.d2i((Float(aLastWidth) * Self.displayRatio_DisplayInfoSingleton))
                            aLastHeight = JR.d2i((Float(aLastHeight) * Self.displayRatio_DisplayInfoSingleton))
                            Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                        Else
                            Self.ratio_DisplayInfoSingleton = 1.0:Float
                            Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                        End If
                    Else
                        If Float(aLastWidth) > Self.scaleLargestTo_DisplayInfoSingleton Then
                            Self.displayRatio_DisplayInfoSingleton = Self.scaleLargestTo_DisplayInfoSingleton / Float(aLastWidth)
                            Self.ratio_DisplayInfoSingleton = Float(aLastWidth) / Self.scaleLargestTo_DisplayInfoSingleton
                            stringMaker_l.delete_(0, stringMaker_l.length())
                            Self.logUtil_t.putF(stringMaker_l.append(Self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(Self.displayRatio_DisplayInfoSingleton).toString(), Self, Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
                            aLastWidth = JR.d2i((Float(aLastWidth) * Self.displayRatio_DisplayInfoSingleton))
                            aLastHeight = JR.d2i((Float(aLastHeight) * Self.displayRatio_DisplayInfoSingleton))
                            Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                        Else
                            Self.ratio_DisplayInfoSingleton = 1.0:Float
                            Self.scalableListener_DisplayInfoSingleton.scale(Self.ratio_DisplayInfoSingleton)
                        End If
                    End If
                End If
                stringMaker_l.delete_(0, stringMaker_l.length())
                Self.logUtil_t.putF(stringMaker_l.append(Self.UPDATE_FROM_ORIENTATION_CHANGE_DisplayInfoSingleton).append(Self.LAST_WIDTH_DisplayInfoSingleton).appendint(aLastWidth).append(Self.LAST_HEIGHT_DisplayInfoSingleton).appendint(aLastHeight).toString(), Self, Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
                Self.xOffset_DisplayInfoSingleton = aFullWidth - aLastWidth
                Self.yOffset_DisplayInfoSingleton = aFullHeight - aLastHeight
                Self.left_DisplayInfoSingleton = Self.scalableListener_DisplayInfoSingleton.getLeft(Self.xOffset_DisplayInfoSingleton)
                Self.top_DisplayInfoSingleton = Self.scalableListener_DisplayInfoSingleton.getTop(Self.yOffset_DisplayInfoSingleton)
                Self.full_DisplayInfoSingleton_u0[Self.WIDTH] = aFullWidth
                Self.full_DisplayInfoSingleton_u0[Self.HEIGHT] = aFullHeight
                Self.last_DisplayInfoSingleton_u0[Self.WIDTH] = aLastWidth
                Self.lastHalf_DisplayInfoSingleton[Self.WIDTH] = (Self.last_DisplayInfoSingleton_u0[Self.WIDTH] Sar 1)
                Self.last_DisplayInfoSingleton_u0[Self.HEIGHT] = aLastHeight
                Self.lastHalf_DisplayInfoSingleton[Self.HEIGHT] = (Self.last_DisplayInfoSingleton_u0[Self.HEIGHT] Sar 1)
                SWTJOGLProcessor_S.getInstance().setCustom(aLastWidth, aLastHeight, Self.ratio_DisplayInfoSingleton)
                Self.add(Self.commonStrings_DisplayInfoSingleton_t.UPDATE)
            End If
        End If
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Return Self.toStringAppend(stringBuffer)
    End Method
    

    Method toStringAppend:String(stringBuffer:StringMaker)
        stringBuffer.append(Self.DISPLAY_INFO_DisplayInfoSingleton)
        stringBuffer.append(Self.FULL_DisplayInfoSingleton_u4)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.WIDTH_LABEL)
        stringBuffer.appendint(Self.full_DisplayInfoSingleton_u0[Self.WIDTH])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(Self.FULL_DisplayInfoSingleton_u4)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.HEIGHT_LABEL)
        stringBuffer.appendint(Self.full_DisplayInfoSingleton_u0[Self.HEIGHT])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(Self.LAST_DisplayInfoSingleton_u4)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.WIDTH_LABEL)
        stringBuffer.appendint(Self.last_DisplayInfoSingleton_u0[Self.WIDTH])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(Self.LAST_DisplayInfoSingleton_u4)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.HEIGHT_LABEL)
        stringBuffer.appendint(Self.last_DisplayInfoSingleton_u0[Self.HEIGHT])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(Self.LAST_HALF_DisplayInfoSingleton)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.WIDTH_LABEL)
        stringBuffer.appendint(Self.lastHalf_DisplayInfoSingleton[Self.WIDTH])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(Self.LAST_HALF_DisplayInfoSingleton)
        stringBuffer.append(Self.commonLabels_DisplayInfoSingleton_t.HEIGHT_LABEL)
        stringBuffer.appendint(Self.lastHalf_DisplayInfoSingleton[Self.HEIGHT])
        stringBuffer.append(Self.commonSeps_DisplayInfoSingleton_t.SPACE)
        stringBuffer.append(JR.iifS(Self.isPortrait(), Self.PORTRAIT_DisplayInfoSingleton, Self.LANDSCAPE_DisplayInfoSingleton))
        Return stringBuffer.toString()
    End Method
    

    Method getTop:Int()
        Return Self.top_DisplayInfoSingleton
    End Method
    

    Method getLeft:Int()
        Return Self.left_DisplayInfoSingleton
    End Method
    

    Method getLastWidth:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.WIDTH]
    End Method
    

    Method getLastHeight:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.HEIGHT]
    End Method
    

    Method getLastHalfWidth:Int()
        Return Self.lastHalf_DisplayInfoSingleton[Self.WIDTH]
    End Method
    

    Method getLastHalfHeight:Int()
        Return Self.lastHalf_DisplayInfoSingleton[Self.HEIGHT]
    End Method
    

    Method getCustomLastWidth:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_WIDTH]
    End Method
    

    Method getCustomLastHeight:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_HEIGHT]
    End Method
    

    Method getRawLastWidth:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.WIDTH]
    End Method
    

    Method getRawLastHeight:Int()
        Return Self.last_DisplayInfoSingleton_u0[Self.HEIGHT]
    End Method
    

    Method setCustom(width:Int, height:Int)
        Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_WIDTH] = width
        Self.lastHalf_DisplayInfoSingleton[Self.CUSTOM_WIDTH] = (Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_WIDTH] Sar 1)
        Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_HEIGHT] = height
        Self.lastHalf_DisplayInfoSingleton[Self.CUSTOM_HEIGHT] = (Self.last_DisplayInfoSingleton_u0[Self.CUSTOM_HEIGHT] Sar 1)
    End Method
    

    Method setScalableListener(scalableListener_l:BaseScalable)
        Self.scalableListener_DisplayInfoSingleton = scalableListener_l
    End Method
    

    Method getScalableListener:ScalableListener()
        Return Self.scalableListener_DisplayInfoSingleton
    End Method
    

    Method getRatio:Float()
        Return Self.ratio_DisplayInfoSingleton
    End Method
    

    Method getDisplayRatio:Float()
        Return Self.displayRatio_DisplayInfoSingleton
    End Method
    

    Method setOffset(left:Int, top:Int)
        Self.left_DisplayInfoSingleton = left
    End Method
    

    Method getxOffset:Int()
        Return Self.xOffset_DisplayInfoSingleton
    End Method
    

    Method getyOffset:Int()
        Return Self.yOffset_DisplayInfoSingleton
    End Method
End Type

Type DisplayInfoSingleton_S
    Global jinst:DisplayInfoSingleton_S
    Field SINGLETON:DisplayInfoSingleton

    Function jc:DisplayInfoSingleton_S()
        If jinst = Null Then
            jinst = New DisplayInfoSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New DisplayInfoSingleton.jinit_DisplayInfoSingleton()
    End Method
    

    Function getInstance:DisplayInfoSingleton()
        Return DisplayInfoSingleton_S.jc().SINGLETON
    End Function
End Type


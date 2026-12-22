' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses LogUtil CommonStrings RendererStrings CanvasStrings DisplayInfoSingleton PreResourceImageUtil SynchObject BasicArrayListD BasicArrayList PreLogUtil CommonLabels OpenGLCapabilities Exception GL10 OpenGLLogUtil LoadTextures ProgressCanvasFactory ProgressCanvas OpenGLImageCacheFactory OpenGLImageCache OpenGLESGraphics Image Runnable OpenGLESImage

Type OpenGLUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_OpenGLUtil_t:CommonStrings
    Field renderStrings_OpenGLUtil:RendererStrings
    Field canvasStrings_t:CanvasStrings
    Field displayInfoSingleton_t:DisplayInfoSingleton
    Field preResourceImageUtil_OpenGLUtil_t:PreResourceImageUtil
    Field lockObject_OpenGLUtil:SynchObject
    Field anyType_OpenGLUtil:SynchObject
    Field list_OpenGLUtil_t:BasicArrayList
    Field runnableList:BasicArrayList
    Field created_OpenGLUtil:Int
    Field surfaceCreatedAndInitialized_OpenGLUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_OpenGLUtil_t = CommonStrings_S.getInstance()
        Self.renderStrings_OpenGLUtil = RendererStrings_S.getInstance()
        Self.canvasStrings_t = CanvasStrings_S.getInstance()
        Self.displayInfoSingleton_t = DisplayInfoSingleton_S.getInstance()
        Self.preResourceImageUtil_OpenGLUtil_t = PreResourceImageUtil_S.getInstance()
        Self.lockObject_OpenGLUtil = New SynchObject.jinit_SynchObject()
        Self.anyType_OpenGLUtil = New SynchObject.jinit_SynchObject()
        Self.list_OpenGLUtil_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.runnableList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.created_OpenGLUtil = False
        Self.surfaceCreatedAndInitialized_OpenGLUtil = False
    End Method

    Method jinit_OpenGLUtil:OpenGLUtil()
        Self.jfields_OpenGLUtil()
        Return Self
    End Method
    

    Method onSurfaceCreated(gl:GL10)
        Try
            If (Not Self.created_OpenGLUtil) Then
                Self.created_OpenGLUtil = True
                Local jhaN87524:String = CommonLabels_S.getInstance().START_LABEL; PreLogUtil_S.put(jhaN87524 + OpenGLCapabilities_S.getInstance().toString(), Self, Self.renderStrings_OpenGLUtil.ON_SURFACE_CREATED)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_OpenGLUtil_t.EXCEPTION_t, Self, Self.renderStrings_OpenGLUtil.ON_SURFACE_CREATED, e)
        End Try
    End Method
    

    Method onSurfaceCreated(gl:GL10, loadTextures_l:LoadTextures)
        Try
            loadTextures_l.load(gl)
            OpenGLLogUtil_S.getInstance().logError(gl)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_OpenGLUtil_t.EXCEPTION_t, Self, Self.renderStrings_OpenGLUtil.ON_SURFACE_CREATED, e)
        End Try
    End Method
    

    Method onSurfaceChanged(gl:GL10, graphics:OpenGLESGraphics)
        If (Not Self.surfaceCreatedAndInitialized_OpenGLUtil) Then
            graphics.init()
            Self.surfaceCreatedAndInitialized_OpenGLUtil = True
        End If
        graphics.update()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.update(graphics)
        (OpenGLImageCache(OpenGLImageCacheFactory_S.getInstance())).update(gl)
        Self.processRunnables()
        Self.set(gl)
    End Method
    

    Method addImage:Image(image_l:Image)
        Local encapsulateImage:Image = Self.preResourceImageUtil_OpenGLUtil_t.encapsulate(image_l)
        If encapsulateImage <> image_l Then
            If 1 Then
                Self.list_OpenGLUtil_t.add(encapsulateImage)
            End If
            Return encapsulateImage
        End If
        Return image_l
    End Method
    

    Method clear()
        If 1 Then
            Self.list_OpenGLUtil_t.clear()
        End If
    End Method
    

    Method addRunnable(runnable_l:Runnable)
        If 1 Then
            If (Not Self.runnableList.contains(runnable_l)) Then
                Self.runnableList.add(runnable_l)
                Self.displayInfoSingleton_t.add(Self.canvasStrings_t.SCALED_IMAGES)
            End If
        End If
    End Method
    

    Method processRunnables()
        If 1 Then
            Local runnable_l:Runnable
            Local size:Int = Self.runnableList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                runnable_l = Runnable(Self.runnableList.get(index))
                runnable_l.run()
                    index :+ 1
                Wend
            End If
            Self.runnableList.clear()
        End If
    End Method
    

    Method set(gl:GL10)
        Local size:Int = Self.list_OpenGLUtil_t.size()
        Local image_l:OpenGLESImage
        If 1 Then
            Local index2:Int = 0
            #jl2
            While index2 < size
            image_l = OpenGLESImage(Self.list_OpenGLUtil_t.get(index2))
            image_l.set(gl)
                index2 :+ 1
            Wend
        End If
    End Method
End Type

Type OpenGLUtil_S
    Global jinst:OpenGLUtil_S
    Field instance:OpenGLUtil

    Function jc:OpenGLUtil_S()
        If jinst = Null Then
            jinst = New OpenGLUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLUtil.jinit_OpenGLUtil()
    End Method
    

    Function getInstance:OpenGLUtil()
        Return OpenGLUtil_S.jc().instance
    End Function
End Type


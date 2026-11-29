' Generated Code Do Not Modify
' package org.allbinary.thread
' juses BaseImageLoadingProcessor LogUtil ABRunnable ImageCache ProgressCanvasFactory ProgressCanvas CommonStrings Exception ImageThreadPool

Type ConcurrentImageLoadingProcessor Extends BaseImageLoadingProcessor
    Field logUtil_t:LogUtil
    Field runnable_ConcurrentImageLoadingProcessor:ABRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ConcurrentImageLoadingProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ConcurrentImageLoadingProcessor:ConcurrentImageLoadingProcessor(imageCache_l:ImageCache)
        Self.jinit_BaseImageLoadingProcessor()
        Self.jfields_ConcurrentImageLoadingProcessor()
        Self.runnable_ConcurrentImageLoadingProcessor = New ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable(Self, imageCache_l)
        Return Self
    End Method
    

    Method runTask()
        If (Not Self.runnable_ConcurrentImageLoadingProcessor.isRunning()) Then
            ImageThreadPool_S.getInstance().runTask(Self.runnable_ConcurrentImageLoadingProcessor)
        End If
    End Method
End Type

Type ConcurrentImageLoadingProcessor_S
    Global jinst:ConcurrentImageLoadingProcessor_S

    Function jc:ConcurrentImageLoadingProcessor_S()
        If jinst = Null Then
            jinst = New ConcurrentImageLoadingProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ConcurrentImageLoadingProcessor_ImageCacheRunnable Extends ABRunnable
    Field jouter_ConcurrentImageLoadingProcessor_ImageCacheRunnable:ConcurrentImageLoadingProcessor
    Field imageCache_ImageCacheRunnable_t:ImageCache
        

        Method jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable:ConcurrentImageLoadingProcessor_ImageCacheRunnable(jouter:ConcurrentImageLoadingProcessor, imageCache_l:ImageCache)
            Self.jouter_ConcurrentImageLoadingProcessor_ImageCacheRunnable = jouter
            Self.jinit_ABRunnable()
            Self.imageCache_ImageCacheRunnable_t = imageCache_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Try
                Self.setRunning(True)
                Self.imageCache_ImageCacheRunnable_t.waitForLoadNow()
                Self.imageCache_ImageCacheRunnable_t.loadImages()
                Self.imageCache_ImageCacheRunnable_t.loadRemainingAnimations()
                Self.setRunning(False)
                Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
                If (Not progressCanvas_l.inProgress) Then
                    progressCanvas_l.endFromInitialLazyLoadingComplete()
                End If
            Catch e:Exception
                Self.setRunning(False)
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type ConcurrentImageLoadingProcessor_ImageCacheRunnable_S
    Global jinst:ConcurrentImageLoadingProcessor_ImageCacheRunnable_S

    Function jc:ConcurrentImageLoadingProcessor_ImageCacheRunnable_S()
        If jinst = Null Then
            jinst = New ConcurrentImageLoadingProcessor_ImageCacheRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressCanvas BasicColor ImageCacheFactory Exception Processor NullPaintable

Type LazyProgressCanvas Extends ProgressCanvas
    

    Method jinit_LazyProgressCanvas:LazyProgressCanvas(title:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ProgressCanvas(title, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
    

    Method start()
        Super.start()
        Self.hasPainted = False
    End Method
    

    Method end_()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.END_METHOD_NAME)
            Self.endActual()
            Self.paintable = Self.GAUGE_PAINTABLE
            ImageCacheFactory_S.getInstance().runTask()
            ImageCacheFactory_S.getInstance().progressEnded()
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.END_METHOD_NAME)
        End Try
    End Method
    

    Method inGame()
        Self.inGameProcessor = Processor_S.getInstance()
    End Method
    

    Method endFromInitialLazyLoadingComplete()
        Super.endFromInitialLazyLoadingComplete()
        Self.paintable = NullPaintable_S.getInstance()
    End Method
    

    Method endIfPaintedSinceStart()
        If (Self.paintable = Self.GAUGE_PAINTABLE) And Self.hasPainted Then
            Self.endFromInitialLazyLoadingComplete()
        End If
    End Method
End Type

Type LazyProgressCanvas_S
    Global jinst:LazyProgressCanvas_S

    Function jc:LazyProgressCanvas_S()
        If jinst = Null Then
            jinst = New LazyProgressCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


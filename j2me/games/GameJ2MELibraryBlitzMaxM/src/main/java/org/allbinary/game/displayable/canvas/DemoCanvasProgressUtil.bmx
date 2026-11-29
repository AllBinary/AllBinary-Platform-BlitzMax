' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses DemoCanvas ProgressCanvasFactory ProgressCanvas PaintableInterface PaintableComposite

Type DemoCanvasProgressUtil Extends JObject

    Method jinit_DemoCanvasProgressUtil:DemoCanvasProgressUtil()
        Return Self
    End Method
End Type

Type DemoCanvasProgressUtil_S
    Global jinst:DemoCanvasProgressUtil_S

    Function jc:DemoCanvasProgressUtil_S()
        If jinst = Null Then
            jinst = New DemoCanvasProgressUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function showProgress(demoCanvas_l:DemoCanvas)
        DemoCanvasProgressUtil_S.showProgressOptionallyInTheBackground(demoCanvas_l, False)
    End Function
    

    Function showProgressOptionallyInTheBackground(demoCanvas_l:DemoCanvas, background:Int)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.startBackground(background)
        Local paintableArray:PaintableInterface[] = New PaintableInterface[2]
        paintableArray[0] = progressCanvas_l
        paintableArray[1] = demoCanvas_l.getDefaultPaintableInterface()
        demoCanvas_l.setDefaultPaintableInterface(New PaintableComposite.jinit_PaintableComposite(paintableArray))
        demoCanvas_l.setPaintableInterface(demoCanvas_l.getDefaultPaintableInterface())
    End Function
End Type


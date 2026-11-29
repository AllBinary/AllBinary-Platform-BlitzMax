' Generated Code Do Not Modify
' package org.allbinary.emulator.device
' juses TrueTypeFontUtilBase LogUtil PreResourceImageUtil OpenGLESImage CommonStrings ResourceUtil File CanvasStrings FileOutputStream MicroemuAndroidImageInterface Bitmap PreLogUtil Exception Typeface Canvas Paint Rect MicroemuAndroidImmutableImage Image GL10 BasicColor

Type TrueTypeFontUtil Extends TrueTypeFontUtilBase
    Field logUtil_t:LogUtil
    Field preResourceImageUtil_t:PreResourceImageUtil
    Field realFontSize_TrueTypeFontUtil:Int
    Field fontImage:OpenGLESImage

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrueTypeFontUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.preResourceImageUtil_t = PreResourceImageUtil_S.getInstance()
        Self.realFontSize_TrueTypeFontUtil = 18
        Self.fontImage = OpenGLESImage_S.jc().NULL_OPENGL_IMAGE
    End Method
    

    Method jinit_TrueTypeFontUtil:TrueTypeFontUtil()
        Self.jinit_TrueTypeFontUtilBase(1)
        Self.jfields_TrueTypeFontUtil()
        Return Self
    End Method
    

    Method saveFontAtlasAsFile()
        Try
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local file_l:File = ResourceUtil_S.getInstance().getContext().getFilesDir()
            Local path:String = JR.str(file_l.getAbsolutePath()) + CanvasStrings_S.getInstance().FONT_ATLAS
            Self.logUtil_t.putF(path, Self, commonStrings_l.CONSTRUCTOR)
            Local fos:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(path)
            Local bitmap_l:Bitmap = (MicroemuAndroidImageInterface(Self.fontImage.openGLBitmap.getImage())).getBitmap()
            bitmap_l.compress(Bitmap_S.jc().CompressFormat.PNG, 100, fos)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION, Self, commonStrings_l.EXCEPTION, e)
        End Try
    End Method
    

    Method getFontBitmapGL:Image(gl:GL10, filename:String, cellSize:Int, basicColor_l:BasicColor)
        If Self.fontImage = OpenGLESImage_S.jc().NULL_OPENGL_IMAGE Then
            Local cellsPerRow2:Int = Self.CELLS_PER_ROW * 2
            Local cellsPerRow3:Int = Self.CELLS_PER_ROW * 3
            Local cellsPerRow4:Int = Self.CELLS_PER_ROW * 4
            Local cellsPerRow5:Int = Self.CELLS_PER_ROW * 5
            Local cellsPerRow6:Int = Self.CELLS_PER_ROW * 6
            Local cellsPerRow7:Int = Self.CELLS_PER_ROW * 7
            Local typeface_l:Typeface = Typeface_S.jc().DEFAULT_
            Local textureSize:Int = Self.getAsTextureSize(Self.CELLS_PER_ROW * cellSize)
            Local bitmap_l:Bitmap = Bitmap_S.createBitmap(textureSize, textureSize, Bitmap_S.jc().Config.ARGB_8888)
            Local canvas_l:Canvas = New Canvas.jinit_Canvas(bitmap_l)
            Local paint_l:Paint = New Paint.jinit_Paint()
            paint_l.setTypeface(typeface_l)
            paint_l.setTextSize(Float(Self.realFontSize_TrueTypeFontUtil))
            paint_l.setAlpha(basicColor_l.alpha)
            paint_l.setColor(basicColor_l.intValue())
            Local biggestHeight:Int = 0
            Local bounds:Rect = New Rect.jinit_Rect()
            Local x:Int = 0
            Local y:Int = 0
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < Self.size
                Self.characterArray[0] = Self.pattern.charAt(index)
                paint_l.getTextBounds(Self.characterArray, 0, 1, bounds)
                Self._characterWidth[index] = bounds.right
                If (bounds.bottom - bounds.top) > biggestHeight Then
                    biggestHeight = bounds.bottom - bounds.top
                End If
                x = (index Mod Self.CELLS_PER_ROW) * cellSize
                x :+ (cellSize Sar 1)
                x :- (Self._characterWidth[index] Sar 1)
                y = 0
                If index >= Self.CELLS_PER_ROW Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow2 Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow3 Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow4 Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow5 Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow6 Then
                    y :+ cellSize
                End If
                If index >= cellsPerRow7 Then
                    y :+ cellSize
                End If
                y :+ cellSize
                y :- (cellSize Sar 2)
                canvas_l.drawText(Self.characterArray, 0, 1, Float(x) - 3.0:Float, Float(y) - 6.0:Float, paint_l)
                    index :+ 1
                Wend
            End If
            canvas_l.save()
            Local image_l:Image = MicroemuAndroidImmutableImage_S.create(bitmap_l)
            Self.fontImage = OpenGLESImage(Self.preResourceImageUtil_t.encapsulate(image_l))
            Return Self.fontImage
        Else
            Return Self.fontImage
        End If
        Return Null
    End Method
    

    Method getFontWidths:Int[](filename:String, fontSize:Int)
        Local typeface_l:Typeface = Typeface_S.jc().DEFAULT_
        Local paint_l:Paint = New Paint.jinit_Paint()
        paint_l.setTypeface(typeface_l)
        paint_l.setTextSize(Float(fontSize))
        paint_l.setARGB(255, 255, 255, 255)
        Local bounds:Rect = New Rect.jinit_Rect()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < Self.size
            Self.characterArray[0] = Self.pattern.charAt(index)
            paint_l.getTextBounds(Self.characterArray, 0, 1, bounds)
            If index < Self.lastCapIndex Then
                If Self.characterArray[0] = Asc("1") Then
                    Self._characterWidth[index] = bounds.right + 3
                ElseIf ((((((Self.characterArray[0] = Asc("J")) Or (Self.characterArray[0] = Asc("V"))) Or (Self.characterArray[0] = Asc("2"))) Or (Self.characterArray[0] = Asc("9"))) Or (Self.characterArray[0] = Asc("I"))) Or (Self.characterArray[0] = Asc("N"))) Or (Self.characterArray[0] = Asc("U")) Then
                    Self._characterWidth[index] = bounds.right + 1
                ElseIf (((Self.characterArray[0] = Asc("4")) Or (Self.characterArray[0] = Asc("C"))) Or (Self.characterArray[0] = Asc("E"))) Or (Self.characterArray[0] = Asc("O")) Then
                    Self._characterWidth[index] = bounds.right - 2
                ElseIf (((((Self.characterArray[0] = Asc("B")) Or (Self.characterArray[0] = Asc("D"))) Or (Self.characterArray[0] = Asc("G"))) Or (Self.characterArray[0] = Asc("H"))) Or (Self.characterArray[0] = Asc("T"))) Or (Self.characterArray[0] = Asc("W")) Then
                    Self._characterWidth[index] = bounds.right - 3
                ElseIf ((Self.characterArray[0] = Asc("A")) Or (Self.characterArray[0] = Asc("Q"))) Or (Self.characterArray[0] = Asc("R")) Then
                    Self._characterWidth[index] = bounds.right - 5
                ElseIf Self.characterArray[0] = Asc("M") Then
                    Self._characterWidth[index] = bounds.right - 6
                ElseIf Self.characterArray[0] = Asc("m") Then
                    Self._characterWidth[index] = bounds.right - 8
                Else
                    Self._characterWidth[index] = bounds.right
                End If
            Else
                If Self.characterArray[0] = Asc(" ") Then
                    Self._characterWidth[index] = bounds.right + 10
                ElseIf (((((Self.characterArray[0] = Asc("l")) Or (Self.characterArray[0] = Asc("i"))) Or (Self.characterArray[0] = Asc("j"))) Or (Self.characterArray[0] = Asc("."))) Or (Self.characterArray[0] = Asc("!"))) Or (Self.characterArray[0] = Asc("|")) Then
                    Self._characterWidth[index] = bounds.right + 6
                ElseIf (((Self.characterArray[0] = Asc("f")) Or (Self.characterArray[0] = Asc("t"))) Or (Self.characterArray[0] = Asc("u"))) Or (Self.characterArray[0] = Asc("v")) Then
                    Self._characterWidth[index] = bounds.right + 1
                ElseIf Self.characterArray[0] = Asc("r") Then
                    Self._characterWidth[index] = bounds.right + 2
                ElseIf (((Self.characterArray[0] = Asc("a")) Or (Self.characterArray[0] = Asc("b"))) Or (Self.characterArray[0] = Asc("g"))) Or (Self.characterArray[0] = Asc("u")) Then
                    Self._characterWidth[index] = bounds.right - 1
                ElseIf (Self.characterArray[0] = Asc("o")) Or (Self.characterArray[0] = Asc("e")) Then
                    Self._characterWidth[index] = bounds.right - 2
                ElseIf Self.characterArray[0] = Asc("m") Then
                    Self._characterWidth[index] = bounds.right - 7
                Else
                    Self._characterWidth[index] = bounds.right
                End If
            End If
                index :+ 1
            Wend
        End If
        Self._characterWidth[0] = (fontSize Sar 1) - 2
        Return Self._characterWidth
    End Method
End Type

Type TrueTypeFontUtil_S
    Global jinst:TrueTypeFontUtil_S
    Field instance:TrueTypeFontUtil

    Function jc:TrueTypeFontUtil_S()
        If jinst = Null Then
            jinst = New TrueTypeFontUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TrueTypeFontUtil.jinit_TrueTypeFontUtil()
    End Method
    

    Function getInstance:TrueTypeFontUtil()
        Return TrueTypeFontUtil_S.jc().instance
    End Function
End Type


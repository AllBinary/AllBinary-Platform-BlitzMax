' Generated Code Do Not Modify
' package org.allbinary.emulator.device
' juses TrueTypeFontUtilBase PreResourceImageUtil OpenGLESImage AvianUtil CanvasStrings OpenGLCapabilities Image ResourceUtil CommonStrings PreLogUtil RuntimeException Exception GL10 BasicColor BasicColorFactory SwtImageLoader SwtImageData SwtPaletteData CommonSeps SwtSWT Graphics Rectangle PointFactory

Type TrueTypeFontUtil Extends TrueTypeFontUtilBase
    Field preResourceImageUtil_TrueTypeFontUtil_t:PreResourceImageUtil
    Field widthFloatArray_TrueTypeFontUtil:Float[]
    Field fontImage:OpenGLESImage
    Field widthScale_TrueTypeFontUtil:Float

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrueTypeFontUtil()
        Self.preResourceImageUtil_TrueTypeFontUtil_t = PreResourceImageUtil_S.getInstance()
        Self.fontImage = OpenGLESImage_S.jc().NULL_OPENGL_IMAGE
    End Method
    

    Method jinit_TrueTypeFontUtil:TrueTypeFontUtil()
        Self.jinit_TrueTypeFontUtilBase(2)
        Self.jfields_TrueTypeFontUtil()
        If AvianUtil_S.isAvian() Then
            Self.widthFloatArray_TrueTypeFontUtil = [Float(1504.0:Float), Float(967.0:Float), Float(527.0:Float), Float(961.0:Float), Float(957.0:Float), Float(1087.0:Float), Float(920.0:Float), Float(954.0:Float), Float(973.0:Float), Float(961.0:Float), Float(955.0:Float), Float(1296.0:Float), Float(1013.0:Float), Float(1106.0:Float), Float(1167.0:Float), Float(815.0:Float), Float(815.0:Float), Float(1216.0:Float), Float(1110.0:Float), Float(170.0:Float), Float(520.0:Float), Float(1056.0:Float), Float(815.0:Float), Float(1448.0:Float), Float(1142.0:Float), Float(1345.0:Float), Float(927.0:Float), Float(1345.0:Float), Float(1030.0:Float), Float(920.0:Float), Float(1096.0:Float), Float(1119.0:Float), Float(1219.0:Float), Float(1841.0:Float), Float(1166.0:Float), Float(1147.0:Float), Float(1005.0:Float), Float(879.0:Float), Float(965.0:Float), Float(792.0:Float), Float(964.0:Float), Float(927.0:Float), Float(753.0:Float), Float(1034.0:Float), Float(916.0:Float), Float(196.0:Float), Float(469.0:Float), Float(877.0:Float), Float(166.0:Float), Float(1563.0:Float), Float(916.0:Float), Float(1007.0:Float), Float(965.0:Float), Float(964.0:Float), Float(631.0:Float), Float(777.0:Float), Float(649.0:Float), Float(917.0:Float), Float(1026.0:Float), Float(1548.0:Float), Float(993.0:Float), Float(1028.0:Float), Float(795.0:Float), Float(241.0:Float), Float(798.0:Float), Float(241.0:Float), Float(905.0:Float), Float(1477.0:Float), Float(393.0:Float), Float(961.0:Float), Float(961.0:Float), Float(961.0:Float), Float(961.0:Float), Float(555.0:Float), Float(1029.0:Float), Float(1010.0:Float), Float(1378.0:Float), Float(952.0:Float), Float(952.0:Float), Float(952.0:Float), Float(952.0:Float), Float(463.0:Float), Float(463.0:Float), Float(926.0:Float), Float(961.0:Float), Float(491.0:Float), Float(930.0:Float), Float(457.0:Float), Float(457.0:Float), Float(644.0:Float), Float(643.0:Float), Float(326.0:Float), Float(186.0:Float), Float(1219.0:Float), Float(241.0:Float), Float(1599.0:Float), Float(961.0:Float), Float(302.0:Float), Float(711.0:Float), Float(961.0:Float), Float(961.0:Float), Float(710.0:Float), Float(141.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float), Float(1504.0:Float)]
        Else
            Self.widthFloatArray_TrueTypeFontUtil = [Float(1504.0:Float), Float(967.0:Float), Float(527.0:Float), Float(961.0:Float), Float(957.0:Float), Float(1087.0:Float), Float(920.0:Float), Float(954.0:Float), Float(973.0:Float), Float(961.0:Float), Float(955.0:Float), Float(1296.0:Float), Float(1013.0:Float), Float(1106.0:Float), Float(1167.0:Float), Float(815.0:Float), Float(815.0:Float), Float(1216.0:Float), Float(1110.0:Float), Float(170.0:Float), Float(520.0:Float), Float(1056.0:Float), Float(815.0:Float), Float(1448.0:Float), Float(1142.0:Float), Float(1345.0:Float), Float(927.0:Float), Float(1345.0:Float), Float(1030.0:Float), Float(920.0:Float), Float(1096.0:Float), Float(1119.0:Float), Float(1219.0:Float), Float(1841.0:Float), Float(1166.0:Float), Float(1147.0:Float), Float(1005.0:Float), Float(879.0:Float), Float(965.0:Float), Float(792.0:Float), Float(964.0:Float), Float(927.0:Float), Float(753.0:Float), Float(1034.0:Float), Float(916.0:Float), Float(196.0:Float), Float(469.0:Float), Float(877.0:Float), Float(166.0:Float), Float(1563.0:Float), Float(916.0:Float), Float(1007.0:Float), Float(965.0:Float), Float(964.0:Float), Float(631.0:Float), Float(777.0:Float), Float(649.0:Float), Float(917.0:Float), Float(1026.0:Float), Float(1548.0:Float), Float(993.0:Float), Float(1028.0:Float), Float(795.0:Float), Float(241.0:Float), Float(798.0:Float), Float(241.0:Float), Float(905.0:Float), Float(1477.0:Float), Float(393.0:Float), Float(961.0:Float), Float(555.0:Float), Float(1029.0:Float), Float(1010.0:Float), Float(1378.0:Float), Float(952.0:Float), Float(463.0:Float), Float(463.0:Float), Float(926.0:Float), Float(961.0:Float), Float(491.0:Float), Float(930.0:Float), Float(457.0:Float), Float(457.0:Float), Float(644.0:Float), Float(643.0:Float), Float(326.0:Float), Float(186.0:Float), Float(1219.0:Float), Float(241.0:Float), Float(1599.0:Float), Float(961.0:Float), Float(302.0:Float), Float(711.0:Float), Float(961.0:Float), Float(961.0:Float), Float(710.0:Float), Float(141.0:Float), Float(1504.0:Float), Float(1504.0:Float)]
        End If
        Self.widthScale_TrueTypeFontUtil = JR.iifF((Self.scale = 2), 1.2:Float, 1.0:Float)
        Return Self
    End Method
    

    Method getFontBitmapGL:Image(gl:GL10, filename:String, cellSize:Int, basicColor_l:BasicColor)
        Try
            If Self.fontImage = OpenGLESImage_S.jc().NULL_OPENGL_IMAGE Then
                Local canvasStrings_l:CanvasStrings = CanvasStrings(CanvasStrings_S.getInstance())
                Local openGLCapabilities_l:OpenGLCapabilities = OpenGLCapabilities(OpenGLCapabilities_S.getInstance())
                If openGLCapabilities_l.isTextureSizeValid(1024) And (Self.scale = 2) Then
                    Local FONT_ATLAS_1024:String = "/font_1024.png"
                    Local image_l:Image = Image(Image_S.createImageFromInputStream(ResourceUtil_S.getInstance().getResourceAsStream(FONT_ATLAS_1024)))
                    image_l.setName(canvasStrings_l.FONT_ATLAS)
                    Self.fontImage = OpenGLESImage(Self.preResourceImageUtil_TrueTypeFontUtil_t.encapsulate(image_l))
                ElseIf openGLCapabilities_l.isTextureSizeValid(512) Then
                    Local FONT_ATLAS_512:String = "/font_512.png"
                    Local image_l:Image = Image(Image_S.createImageFromInputStream(ResourceUtil_S.getInstance().getResourceAsStream(FONT_ATLAS_512)))
                    image_l.setName(canvasStrings_l.FONT_ATLAS)
                    Self.fontImage = OpenGLESImage(Self.preResourceImageUtil_TrueTypeFontUtil_t.encapsulate(image_l))
                Else
                    Local FONT_ATLAS_512:String = "/font_512.png"
                    Local image_l:Image = Image(Image_S.createImageFromInputStream(ResourceUtil_S.getInstance().getResourceAsStream(FONT_ATLAS_512)))
                    image_l.setName(canvasStrings_l.FONT_ATLAS)
                    Self.fontImage = OpenGLESImage(Self.preResourceImageUtil_TrueTypeFontUtil_t.encapsulate(image_l))
                End If
                Return Self.fontImage
            Else
                Return Self.fontImage
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.EXCEPTION_t, e)
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Method
    

    Method saveFontAtlasAsFile()
        Local image_l:Image = Self.getFontBitmap("", Self.cellSize, BasicColorFactory_S.getInstance().WHITE)
        Local imageLoader_l:SwtImageLoader = New SwtImageLoader.jinit_SwtImageLoader()
        Local width:Int = image_l.getWidth()
        Local height:Int = image_l.getHeight()
        Local pixels:Int[] = New Int[width * height]
        image_l.getRGB(pixels, 0, width, 0, 0, width, height)
        Local imageData_l:SwtImageData = New SwtImageData.jinit_SwtImageData(width, height, 32, New SwtPaletteData.jinit_SwtPaletteData($FF0000, $FF00, $FF))
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < pixels.Length
            pixels[index] :& $FFFFFF
                index :+ 1
            Wend
        End If
        If 1 Then
            Local row:Int = 0
            #jl2
            While row < height
            imageData_l.setPixels_iiiaii(0, row, width, pixels, row * width)
                row :+ 1
            Wend
        End If
        imageData_l.transparentPixel = imageData_l.getPixel(0, 0)
        imageLoader_l.data = [SwtImageData(imageData_l)]
        imageLoader_l.save(CommonSeps_S.getInstance().PERIOD + CanvasStrings_S.getInstance().FONT_ATLAS, SwtSWT_S.jc().IMAGE_PNG)
    End Method
    

    Method getFontBitmap:Image(filename:String, cellSize:Int, basicColor_l:BasicColor)
        Local cellsPerRow2:Int = Self.CELLS_PER_ROW * 2
        Local cellsPerRow3:Int = Self.CELLS_PER_ROW * 3
        Local cellsPerRow4:Int = Self.CELLS_PER_ROW * 4
        Local cellsPerRow5:Int = Self.CELLS_PER_ROW * 5
        Local cellsPerRow6:Int = Self.CELLS_PER_ROW * 6
        Local cellsPerRow7:Int = Self.CELLS_PER_ROW * 7
        Local image_l:Image = Image(Image_S.createImageWH(Self.textureSize, Self.textureSize))
        Local graphics_l:Graphics = image_l.getGraphics()
        graphics_l.setColor(basicColor_l.intValue())
        Local biggestHeight:Int = 0
        Local bounds:Rectangle = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().createXY(0, 0), cellSize, cellSize)
        Local x:Int = 0
        Local y:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < Self.size
            Self.characterArray[0] = (Self.pattern_t)[index]
            Self._characterWidth[index] = bounds.getMaxX()
            If (bounds.getMaxY() - bounds.getPoint().getX()) > biggestHeight Then
                biggestHeight = bounds.getMaxY() - bounds.getPoint().getX()
            End If
            x = (index Mod Self.CELLS_PER_ROW) * cellSize
            x :+ (cellSize Sar 1)
            x :- (Self._characterWidth[index] Sar 1)
            y = -(cellSize Sar 1)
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
            graphics_l.drawChar(Self.characterArray[0], x, y, 0)
                index :+ 1
            Wend
        End If
        Return image_l
    End Method
    

    Method getFontWidths:Int[](filename:String, fontSize:Int)
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < Self.size
            Self.characterArray[0] = (Self.pattern_t)[index]
            If Self.characterArray[0] = Asc(" ") Then
                Self._characterWidth[index] = (fontSize / 4)
            Else
                Local shortPatternIndex:Int = JR.indexOf(Self.shortPattern, Chr(Self.characterArray[0]))
                Local w:Int = JR.d2i((Self.widthFloatArray_TrueTypeFontUtil[shortPatternIndex] / 75.0:Float)) + 19
                Self._characterWidth[index] = w
                If (Self.characterArray[0] = Asc(".")) Or (Self.characterArray[0] = Asc("1")) Then
                    Self._characterWidth[index] :+ 4
                End If
                If (Self.characterArray[0] >= Asc("a")) And (Self.characterArray[0] < Asc("k")) Then
                    Self._characterWidth[index] :- 2
                End If
                If (Self.characterArray[0] >= Asc("k")) And (Self.characterArray[0] < Asc("v")) Then
                    Self._characterWidth[index] :- 4
                End If
                If (Self.characterArray[0] >= Asc("v")) And (Self.characterArray[0] < Asc("z")) Then
                    Self._characterWidth[index] :- 8
                End If
                If Self.characterArray[0] = Asc("D") Then
                    Self._characterWidth[index] :- 4
                End If
                If (Self.characterArray[0] >= Asc("A")) And (Self.characterArray[0] <= Asc("Z")) Then
                    Self._characterWidth[index] :- 2
                End If
            End If
            Self._characterWidth[index] = Int((Self._characterWidth[index] * Self.widthScale_TrueTypeFontUtil))
                index :+ 1
            Wend
        End If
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


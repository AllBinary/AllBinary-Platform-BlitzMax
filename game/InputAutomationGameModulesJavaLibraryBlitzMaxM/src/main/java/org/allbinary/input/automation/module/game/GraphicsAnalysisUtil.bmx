' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses JInteger ColorCacheFactory AutomaticCacheInterface ColorCacheable Color BufferedImage Exception

Type GraphicsAnalysisUtil Extends JObject
    

    Method jinit_GraphicsAnalysisUtil:GraphicsAnalysisUtil()
        Return Self
    End Method
End Type

Type GraphicsAnalysisUtil_S
    Global jinst:GraphicsAnalysisUtil_S
    Field MAX:Int

    Function jc:GraphicsAnalysisUtil_S()
        If jinst = Null Then
            jinst = New GraphicsAnalysisUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX = 122
    End Method
    

    Function getNominator:Double(bufferedImage_l:BufferedImage, min_x:JInteger, max_x:JInteger, y:JInteger)
        If 1 Then
            Local index:Int = max_x.intValue()
            #jl1
            While index > min_x.intValue()
            Local colorInteger:JInteger = JInteger_S.valueOf(bufferedImage_l.getRGB(index, y.intValue()))
            Local automaticCacheInterface_l:AutomaticCacheInterface = ColorCacheFactory_S.getInstance()
            Local colorCacheable_l:ColorCacheable = ColorCacheable(automaticCacheInterface_l.get(colorInteger))
            Local color_l:Color = colorCacheable_l.getColor()
            If ((color_l.getRed() < GraphicsAnalysisUtil_S.jc().MAX) And (color_l.getGreen() < GraphicsAnalysisUtil_S.jc().MAX)) And (color_l.getBlue() < GraphicsAnalysisUtil_S.jc().MAX) Then
            Else
                Return Double((index - min_x.intValue()))
            End If
                index :- 1
            Wend
        End If
        Return 0.0:Double
    End Function
End Type


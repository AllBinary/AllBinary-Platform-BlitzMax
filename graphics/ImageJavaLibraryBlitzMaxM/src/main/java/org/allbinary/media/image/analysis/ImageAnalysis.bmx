' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses LogUtil CommonStrings CommonLabels ImageAnalysisResults BufferedImage ColorRangeInterface Exception JInteger ColorCacheFactory ColorCacheable Color ColorAverage ImageColorResults

Type ImageAnalysis Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageAnalysis()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageAnalysis:ImageAnalysis()
        Self.jfields_ImageAnalysis()
        Return Self
    End Method
    

    Method process:ImageAnalysisResults[](bufferedImageArray:BufferedImage[], colorRangeInterface_l:ColorRangeInterface)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + colorRangeInterface_l.toString(), Self, commonStrings_l.PROCESS)
        Local imageAnalysisResultsArray:ImageAnalysisResults[] = New ImageAnalysisResults[bufferedImageArray.Length]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageArray.Length
            imageAnalysisResultsArray[index] = ImageAnalysis_S.process(bufferedImageArray[index], colorRangeInterface_l)
                index :+ 1
            Wend
        End If
        Return imageAnalysisResultsArray
    End Method
End Type

Type ImageAnalysis_S
    Global jinst:ImageAnalysis_S
    Field instance:ImageAnalysis

    Function jc:ImageAnalysis_S()
        If jinst = Null Then
            jinst = New ImageAnalysis_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageAnalysis.jinit_ImageAnalysis()
    End Method
    

    Function getInstance:ImageAnalysis()
        Return ImageAnalysis_S.jc().instance
    End Function
    

    Function process:ImageAnalysisResults(bufferedImage_l:BufferedImage, colorRangeInterface_l:ColorRangeInterface)
        Local imageAnalysisResults_l:ImageAnalysisResults = New ImageAnalysisResults.jinit_ImageAnalysisResults()
        Local redTotal:Long = 0:Long
        Local greenTotal:Long = 0:Long
        Local blueTotal:Long = 0:Long
        If 1 Then
            Local indexY:Int = 0
            #jl2
            While indexY < bufferedImage_l.getHeight()
            If 1 Then
                Local indexX:Int = 0
                #jl3
                While indexX < bufferedImage_l.getWidth()
                Local keyInteger:JInteger = JInteger_S.valueOf(bufferedImage_l.getRGB(indexX, indexY))
                Local colorCacheable_l:ColorCacheable = ColorCacheable(ColorCacheFactory_S.getInstance().get(keyInteger))
                Local color_l:Color = colorCacheable_l.getColor()
                ImageAnalysis_S.processColorRangeResults(imageAnalysisResults_l, colorRangeInterface_l, color_l)
                ImageAnalysis_S.processImageColorResults(imageAnalysisResults_l.getImageColorResults(), colorRangeInterface_l, color_l)
                redTotal :+ Long(color_l.getRed())
                greenTotal :+ Long(color_l.getGreen())
                blueTotal :+ Long(color_l.getBlue())
                    indexX :+ 1
                Wend
            End If
                indexY :+ 1
            Wend
        End If
        Local totalPixels:Long = imageAnalysisResults_l.getImageColorRangeResults().getTotalPixelsChecked()
        Local colorAverage_l:ColorAverage = imageAnalysisResults_l.getImageColorResults().getColorAverage()
        colorAverage_l.setAvgRed(Float(redTotal) / Float(totalPixels))
        colorAverage_l.setAvgGreen(Float(greenTotal) / Float(totalPixels))
        colorAverage_l.setAvgBlue(Float(blueTotal) / Float(totalPixels))
        Return imageAnalysisResults_l
    End Function
    

    Function processColorRangeResults(imageAnalysisResults_l:ImageAnalysisResults, colorRangeInterface_l:ColorRangeInterface, color_l:Color)
        If colorRangeInterface_l.isInRange(color_l) Then
            imageAnalysisResults_l.getImageColorRangeResults().addMatchingPixelsChecked()
        Else
        End If
        imageAnalysisResults_l.getImageColorRangeResults().addTotalPixelsChecked()
    End Function
    

    Function processImageColorResults(imageColorResults_l:ImageColorResults, colorRangeInterface_l:ColorRangeInterface, color_l:Color)
        If color_l.getRed() < imageColorResults_l.getColorRange().getMinRed() Then
            imageColorResults_l.getColorRange().setMinRed(color_l.getRed())
        End If
        If color_l.getGreen() < imageColorResults_l.getColorRange().getMinGreen() Then
            imageColorResults_l.getColorRange().setMinGreen(color_l.getGreen())
        End If
        If color_l.getBlue() < imageColorResults_l.getColorRange().getMinBlue() Then
            imageColorResults_l.getColorRange().setMinBlue(color_l.getBlue())
        End If
        If color_l.getRed() > imageColorResults_l.getColorRange().getMaxRed() Then
            imageColorResults_l.getColorRange().setMaxRed(color_l.getRed())
        End If
        If color_l.getGreen() > imageColorResults_l.getColorRange().getMaxGreen() Then
            imageColorResults_l.getColorRange().setMaxGreen(color_l.getGreen())
        End If
        If color_l.getBlue() > imageColorResults_l.getColorRange().getMaxBlue() Then
            imageColorResults_l.getColorRange().setMaxBlue(color_l.getBlue())
        End If
    End Function
End Type


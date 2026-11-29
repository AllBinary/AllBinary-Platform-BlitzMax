' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonSeps CommonStrings BufferedImage ImageUtil StringMaker ImageUnifierProperties JInteger ImageUnifierCell ImageUnifierUtil ImageProcessorInput ImageProcessedVisitor Exception

Type SpriteSplitterUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonSeps_SpriteSplitterUtil_t:CommonSeps
    Field commonStrings_SpriteSplitterUtil_t:CommonStrings
    Field ANIMATIONS_LABELS:String[]
    Field DIRECTIONAL_ANIMATIONS:String
    Field HORIZONTAL_ANIMATIONS:String
    Field HORIZONTAL_SPRITE:String
    Field ROW_NAME_SpriteSplitterUtil:String[]
    Field _ROW_SpriteSplitterUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpriteSplitterUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonSeps_SpriteSplitterUtil_t = CommonSeps_S.getInstance()
        Self.commonStrings_SpriteSplitterUtil_t = CommonStrings_S.getInstance()
        Self.ANIMATIONS_LABELS = [String("Row Total:"), String("Column Total:"), String("Column Total:"), String("Row Total:"), String("Column Total:"), String("Row Total:")]
        Self.DIRECTIONAL_ANIMATIONS = "Directional DLRU"
        Self.HORIZONTAL_ANIMATIONS = "Horizontal Animations"
        Self.HORIZONTAL_SPRITE = "Horizontal A=R=Y F=C=X"
        Self.ROW_NAME_SpriteSplitterUtil = [String("idle"), String("walk"), String("attack"), String("defeat")]
        Self._ROW_SpriteSplitterUtil = "_row"
    End Method

    Method jinit_SpriteSplitterUtil:SpriteSplitterUtil()
        Self.jfields_SpriteSplitterUtil()
        Return Self
    End Method
    

    Method process(imageProcessorInput_l:ImageProcessorInput, totalFrames:Int, totalAnimations:Int, widthReduction:Int, heightReduction:Int, increaseWidth:Int, increaseHeight:Int, spriteType:String, visitor:ImageProcessedVisitor)
        Local bufferedImage_l:BufferedImage
        Local generatedBufferedImageArray:BufferedImage[][]
        Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageArray.Length
            bufferedImage_l = bufferedImageArray[index]
            Self.logUtil_t.putF(spriteType, Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
            If spriteType = Self.HORIZONTAL_SPRITE Then
                Local cellHeight:Int = bufferedImage_l.getHeight() / totalAnimations
                Local cellWidth:Int = bufferedImage_l.getWidth() / totalFrames
                Local columns:Int = totalFrames
                Local rows:Int = totalAnimations
                generatedBufferedImageArray = SpriteSplitterUtil_S.jnewArray2_BufferedImage(rows, columns)
                Self.logUtil_t.putF((("Processing Individual Cells columns: " + String(columns)) + " rows: ") + String(rows), Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
                Self.logUtil_t.putF((("Processing Individual Cells cellHeight: " + String(cellHeight)) + " cellWidth: ") + String(cellWidth), Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
                Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
                Local nameEnding:String = Null
                Local x:Int = 0
                Local y:Int = 0
                If 1 Then
                    Local index2:Int = 0
                    #jl6
                    While index2 < rows
                    y = cellHeight * index2
                    If 1 Then
                        Local index3:Int = 0
                        #jl7
                        While index3 < columns
                        x = cellWidth * index3
                        generatedBufferedImageArray[index2][index3] = bufferedImage_l.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2))
                        If (increaseWidth <> 0) Or (increaseHeight <> 0) Then
                            generatedBufferedImageArray[index2][index3] = imageUtil_l.createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, False, True)
                        End If
                        nameEnding = New StringMaker.jinit_StringMaker().appendint(index2).append(Self.commonSeps_SpriteSplitterUtil_t.UNDERSCORE).appendint(index3).toString()
                        visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index)
                            index3 :+ 1
                        Wend
                    End If
                        index2 :+ 1
                    Wend
                End If
                Self.logUtil_t.putF("Processing Rows from Cells", Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
                Local imageUnifierProperties_l:ImageUnifierProperties = New ImageUnifierProperties.jinit_ImageUnifierProperties()
                imageUnifierProperties_l.setRows(JInteger_S.valueOf(1))
                imageUnifierProperties_l.setColumns(JInteger_S.valueOf(columns))
                Local imageUnifierCell_l:ImageUnifierCell = New ImageUnifierCell.jinit_ImageUnifierCell(JInteger_S.valueOf(cellWidth - (2 * widthReduction)), JInteger_S.valueOf(cellHeight - (2 * heightReduction)))
                imageUnifierProperties_l.setImageUnifierCell(imageUnifierCell_l)
                If 1 Then
                    Local index2:Int = 0
                    #jl8
                    While index2 < rows
                    y = cellHeight * index2
                    Local tempBufferedImageArray:BufferedImage[] = New BufferedImage[columns]
                    If 1 Then
                        Local index3:Int = 0
                        #jl9
                        While index3 < columns
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                        nameEnding = New StringMaker.jinit_StringMaker().appendint(index2).append(Self.commonSeps_SpriteSplitterUtil_t.UNDERSCORE).appendint(1).append(Self._ROW_SpriteSplitterUtil).toString()
                            index3 :+ 1
                        Wend
                    End If
                    Local generatedBufferedImage:BufferedImage = ImageUnifierUtil_S.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties_l)
                    visitor.visit(generatedBufferedImage, nameEnding, index)
                        index2 :+ 1
                    Wend
                End If
            ElseIf spriteType = Self.HORIZONTAL_ANIMATIONS Then
            ElseIf spriteType = Self.DIRECTIONAL_ANIMATIONS Then
                Local totalFrames2:Int = 4
                Local cellHeight:Int = bufferedImage_l.getHeight() / totalFrames2
                Local cellWidth:Int = bufferedImage_l.getWidth() / totalAnimations
                Local columns:Int = totalAnimations
                Local rows:Int = totalFrames2
                generatedBufferedImageArray = SpriteSplitterUtil_S.jnewArray2_BufferedImage(rows, columns)
                Self.logUtil_t.putF("Processing Individual Cells for each Direction", Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
                Local nameEnding:String = Null
                Local x:Int = 0
                Local y:Int = 0
                If 1 Then
                    Local index2:Int = 0
                    #jl2
                    While index2 < rows
                    y = cellHeight * index2
                    If 1 Then
                        Local index3:Int = 0
                        #jl3
                        While index3 < columns
                        x = cellWidth * index3
                        generatedBufferedImageArray[index2][index3] = bufferedImage_l.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2))
                        If (increaseWidth <> 0) Or (increaseHeight <> 0) Then
                            generatedBufferedImageArray[index2][index3] = ImageUtil_S.getInstance().createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, False, True)
                        End If
                        nameEnding = New StringMaker.jinit_StringMaker().append(Self.commonStrings_SpriteSplitterUtil_t.DIRECTION_NAME[index2]).append(Self.commonSeps_SpriteSplitterUtil_t.UNDERSCORE).appendint(index3).toString()
                        visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index)
                            index3 :+ 1
                        Wend
                    End If
                        index2 :+ 1
                    Wend
                End If
                Local imageUnifierProperties_l:ImageUnifierProperties = New ImageUnifierProperties.jinit_ImageUnifierProperties()
                imageUnifierProperties_l.setRows(JInteger_S.valueOf(1))
                imageUnifierProperties_l.setColumns(JInteger_S.valueOf(columns))
                Local imageUnifierCell_l:ImageUnifierCell = New ImageUnifierCell.jinit_ImageUnifierCell(JInteger_S.valueOf(cellWidth - (2 * widthReduction)) + increaseWidth, JInteger_S.valueOf((cellHeight - (2 * heightReduction)) + increaseHeight))
                imageUnifierProperties_l.setImageUnifierCell(imageUnifierCell_l)
                Self.logUtil_t.putF("Processing Rows from Cells for each Direction", Self, Self.commonStrings_SpriteSplitterUtil_t.RUN)
                If 1 Then
                    Local index2:Int = 0
                    #jl4
                    While index2 < rows
                    y = cellHeight * index2
                    Local tempBufferedImageArray:BufferedImage[] = New BufferedImage[columns]
                    If 1 Then
                        Local index3:Int = 0
                        #jl5
                        While index3 < columns
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                        nameEnding = New StringMaker.jinit_StringMaker().append(Self.commonStrings_SpriteSplitterUtil_t.DIRECTION_NAME[index2]).append(Self.commonSeps_SpriteSplitterUtil_t.UNDERSCORE).appendint(1).append(Self._ROW_SpriteSplitterUtil).toString()
                            index3 :+ 1
                        Wend
                    End If
                    Local generatedBufferedImage:BufferedImage = ImageUnifierUtil_S.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties_l)
                    visitor.visit(generatedBufferedImage, nameEnding, index)
                        index2 :+ 1
                    Wend
                End If
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type SpriteSplitterUtil_S
    Global jinst:SpriteSplitterUtil_S
    Field instance:SpriteSplitterUtil

    Function jc:SpriteSplitterUtil_S()
        If jinst = Null Then
            jinst = New SpriteSplitterUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SpriteSplitterUtil.jinit_SpriteSplitterUtil()
    End Method

    Function jnewArray2_BufferedImage:BufferedImage[][](a:Int, b:Int)
        Local result:BufferedImage[][] = New BufferedImage[][a]
        For Local i:Int = 0 Until a
            result[i] = New BufferedImage[b]
        Next
        Return result
    End Function
    

    Function getInstance:SpriteSplitterUtil()
        Return SpriteSplitterUtil_S.jc().instance
    End Function
End Type


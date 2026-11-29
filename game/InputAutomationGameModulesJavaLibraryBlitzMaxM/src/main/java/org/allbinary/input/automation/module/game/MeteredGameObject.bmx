' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses MeteredGameObjectInterface JDouble JInteger GraphicsAnalysisUtil BufferedImage Exception StringMaker CommonSeps

Type MeteredGameObject Extends JObject Implements MeteredGameObjectInterface
    Field ratios_MeteredGameObject:JDouble[]
    Field good_MeteredGameObject:Int
    Field dropping_MeteredGameObject:Int
    Field minX_MeteredGameObject:JInteger
    Field maxX_MeteredGameObject:JInteger
    Field y_MeteredGameObject:JInteger
    Field size_MeteredGameObject:JInteger
    Field RATIOS_LABEL_MeteredGameObject:String
    Field IS_GOOD_LABEL_MeteredGameObject:String
    Field IS_DROPPPING_LABEL_MeteredGameObject:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MeteredGameObject()
        Self.good_MeteredGameObject = False
        Self.dropping_MeteredGameObject = False
        Self.RATIOS_LABEL_MeteredGameObject = "Ratios: "
        Self.IS_GOOD_LABEL_MeteredGameObject = "isGood: "
        Self.IS_DROPPPING_LABEL_MeteredGameObject = "isDropping: "
    End Method
    

    Method jinit_MeteredGameObject:MeteredGameObject(bufferedImage_l:BufferedImage[], minX:JInteger, maxX:JInteger, y:JInteger)
        Self.jfields_MeteredGameObject()
        Self.setRatios(New JDouble[bufferedImage_l.Length])
        Self.setMinX(minX)
        Self.setMaxX(maxX)
        Self.setY(y)
        Self.setSize(maxX - minX)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImage_l.Length
            Local nominator:Double = GraphicsAnalysisUtil_S.getNominator(bufferedImage_l[index], Self.getMinX(), Self.getMaxX(), Self.getY())
            Self.getRatios()[index] = New JDouble.jinit_JDouble(nominator / Self.getSize())
                index :+ 1
            Wend
        End If
        If Self.getRatios()[bufferedImage_l.Length - 1].doubleValue() > Double(0.93:Float) Then
            Self.setGood(True)
        Else
            Self.setGood(False)
        End If
        If Self.getRatios()[bufferedImage_l.Length - 1].doubleValue() < Self.getRatios()[0].doubleValue() Then
            Self.setDropping(True)
        Else
            Self.setDropping(False)
        End If
        Return Self
    End Method
    

    Method isGood:Int()
        Return Self.good_MeteredGameObject
    End Method
    

    Method setGood(good:Int)
        Self.good_MeteredGameObject = good
    End Method
    

    Method isDropping:Int()
        Return Self.dropping_MeteredGameObject
    End Method
    

    Method setDropping(dropping:Int)
        Self.dropping_MeteredGameObject = dropping
    End Method
    

    Method getRatios:JDouble[]()
        Return Self.ratios_MeteredGameObject
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.RATIOS_LABEL_MeteredGameObject)
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < Self.getRatios().Length
            stringBuffer.append(Self.getRatios()[index].toString())
            If index < (Self.getRatios().Length - 1) Then
                stringBuffer.append(commonSeps_l.COMMA_SEP)
            End If
                index :+ 1
            Wend
        End If
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.IS_GOOD_LABEL_MeteredGameObject)
        stringBuffer.appendboolean(Self.isGood())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.IS_DROPPPING_LABEL_MeteredGameObject)
        stringBuffer.appendboolean(Self.isDropping())
        Return stringBuffer.toString()
    End Method
    

    Method setRatios(ratios:JDouble[])
        Self.ratios_MeteredGameObject = ratios
    End Method
    

    Method getMinX:JInteger()
        Return Self.minX_MeteredGameObject
    End Method
    

    Method setMinX(minX:JInteger)
        Self.minX_MeteredGameObject = minX
    End Method
    

    Method getMaxX:JInteger()
        Return Self.maxX_MeteredGameObject
    End Method
    

    Method setMaxX(maxX:JInteger)
        Self.maxX_MeteredGameObject = maxX
    End Method
    

    Method getY:JInteger()
        Return Self.y_MeteredGameObject
    End Method
    

    Method setY(y:JInteger)
        Self.y_MeteredGameObject = y
    End Method
    

    Method getSize:JInteger()
        Return Self.size_MeteredGameObject
    End Method
    

    Method setSize(size:JInteger)
        Self.size_MeteredGameObject = size
    End Method
End Type

Type MeteredGameObject_S
    Global jinst:MeteredGameObject_S

    Function jc:MeteredGameObject_S()
        If jinst = Null Then
            jinst = New MeteredGameObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthBarAnimation Rectangle BasicColorFactory AllBinaryLayer Exception ColorBufferList Number3dBufferList Object3dProcessorUtil Object3dProcessor OpenGLESGraphics GL10 ViewPositionBase Number3d Graphics

Type HealthBarThreedAnimation Extends HealthBarAnimation
    Field rectangle_HealthBarThreedAnimation_t:Rectangle
    Field basicColorFactory_HealthBarThreedAnimation_t:BasicColorFactory
    Field object3dProcessor_HealthBarThreedAnimation_t:Object3dProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HealthBarThreedAnimation()
        Self.basicColorFactory_HealthBarThreedAnimation_t = BasicColorFactory_S.getInstance()
        Self.object3dProcessor_HealthBarThreedAnimation_t = Object3dProcessorUtil_S.getInstance().getInstanceObject3dProcessor()
    End Method
    

    Method jinit_HealthBarThreedAnimation:HealthBarThreedAnimation(layerInterface:AllBinaryLayer, location:Int)
        Self.jinit_HealthBarAnimation(layerInterface, location)
        Self.jfields_HealthBarThreedAnimation()
        Self.basicColor_t = Self.basicColorFactory_HealthBarThreedAnimation_t.GREEN
        Self.colorP = Self.basicColor_t.intValue()
        Self.rectangle_HealthBarThreedAnimation_t = New Rectangle.jinit_Rectangle(0, 0, 1, 1, Self.basicColor_t)
        Self.rectangle_HealthBarThreedAnimation_t.setDoubleSidedEnabled(True)
        Self.rectangle_HealthBarThreedAnimation_t.setNormalsEnabled(False)
        Self.rectangle_HealthBarThreedAnimation_t.setTexturesEnabled(False)
        Return Self
    End Method
    

    Method updateColor()
        Local colorBufferList_l:ColorBufferList = Self.rectangle_HealthBarThreedAnimation_t.getVertices().getColor4BufferList()
        Local size:Int = colorBufferList_l.size()
        If 1 Then
            Local index:Int = size
            #jl1
            While JR.preAddI(index, -1) >= 0
            colorBufferList_l.set(index, Self.basicColor_t)
            Wend
        End If
    End Method
    

    Method updateSize()
        Local number3dBufferList_l:Number3dBufferList = Self.rectangle_HealthBarThreedAnimation_t.getVertices().getPointsOnFacesNumber3dBufferList()
        Local width:Int = Self.x2
        Local height:Int = Self.thickness * 2
        Local segsH:Int = 1
        Local segsW:Int = 1
        Local row:Int = 0
        Local col:Int = 0
        Local w:Float = Float(width / segsW)
        Local h:Float = Float(height / segsH)
        Local width5:Float = Float(width) / 2.0:Float
        Local height5:Float = Float(height) / 2.0:Float
        Local index:Int = 0
        
        row = 0
        #jl2
        While row <= segsH
            
            col = 0
            #jl3
            While col <= segsW
                number3dBufferList_l.set(JR.postAddI(index, 1), (Float(col) * w) - width5, (Float(row) * h) - height5, 0.0:Float)
                col :+ 1
            Wend
            row :+ 1
        Wend
    End Method
    

    Method onHealthChange(newX2:Int)
        Super.onHealthChange(newX2)
        Self.updateColor()
        Self.updateSize()
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Local openGLESGraphics_l:OpenGLESGraphics = OpenGLESGraphics(graphics_l)
        Local gl:GL10 = openGLESGraphics_l.getGl10()
        Local viewPosition:ViewPositionBase = Self.allbinaryLayer_t.getViewPosition()
        Local positionNumber3d:Number3d = Self.rectangle_HealthBarThreedAnimation_t.getPosition()
        positionNumber3d.x = -(Float(viewPosition.getX()))
        positionNumber3d.z = -(Float(viewPosition.getY()))
        positionNumber3d.y = Float(viewPosition.getZ() + Self.allbinaryLayer_t.getHeight())
        Self.object3dProcessor_HealthBarThreedAnimation_t.drawObject(gl, Self.rectangle_HealthBarThreedAnimation_t)
    End Method
End Type

Type HealthBarThreedAnimation_S
    Global jinst:HealthBarThreedAnimation_S

    Function jc:HealthBarThreedAnimation_S()
        If jinst = Null Then
            jinst = New HealthBarThreedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Cardinal
    import Finite
    import Geometry
    import IEC_61966
    import ISO_32000_2_Terms_and_definitions
    import ISO_32000_2_Syntax
    import ISO_32000_2_Graphics
    import Interval
    import Numeric
    import Quantizer
    import Space
    import Synchronization
    import Tagged
    import Testing

    extension Allocations {
        @Test
        func `a stack keeps its states`() {
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.init(initial:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Graphics.State.Stack<Int>(initial: 1))
            }
        }

        @Test
        func `refusing a short jpeg`() {
            Self.record("ISO.`32000`.`2`.Image.init(jpeg:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Image(jpeg: [Byte(bitPattern: 1)])) } catch {}
            }
        }

        @Test
        func `a rectangle's object keeps its four numbers`() {
            Self.record("ISO.`32000`.`2`.COS.Object.init(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.Object(ISO.`32000`.`2`.UserSpace.Rectangle.a4))
            }
        }
        @Test
        func `a stack concatenates a transform in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.concatenate(_:)", expected: 0) {
                do { try stack.concatenate(.init(rows: [[1, 0, 2], [0, 1, 3], [0, 0, 1]])) } catch {}
            }
        }

        @Test
        func `a stack translates in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.translate(dx:dy:)", expected: 0) {
                stack.translate(dx: 2, dy: 3)
            }
        }

        @Test
        func `a stack scales in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.scale(x:y:)", expected: 0) {
                stack.scale(x: 2, y: 3)
            }
        }

        @Test
        func `a stack rotates in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.rotate(_:)", expected: 0) {
                stack.rotate(Angle.Radian.Value<Double>(1))
            }
        }

        @Test
        func `a stack sets its fill color in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setFillColor(_:)", expected: 0) {
                stack.setFillColor(.gray(0.5))
            }
        }

        @Test
        func `a stack sets its stroke color in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setStrokeColor(_:)", expected: 0) {
                stack.setStrokeColor(.gray(0.5))
            }
        }

        @Test
        func `a stack sets its line width in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setLineWidth(_:)", expected: 0) {
                stack.setLineWidth(2)
            }
        }

        @Test
        func `a stack sets its line cap in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setLineCap(_:)", expected: 0) {
                stack.setLineCap(.round)
            }
        }

        @Test
        func `a stack sets its line join in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setLineJoin(_:)", expected: 0) {
                stack.setLineJoin(.round)
            }
        }

        @Test
        func `a stack sets its dash pattern in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.Graphics.State.Device.Independent(textState: ()))
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setDashPattern(_:)", expected: 0) {
                stack.setDashPattern(.solid)
            }
        }
    }
#endif

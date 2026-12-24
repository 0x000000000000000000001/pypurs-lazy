# pypurs: raw
def defer(thunk):
    state = [False, None, thunk]

    def _force():
        if state[0]:
            return state[1]
        val = state[2](None)
        state[0] = True
        state[1] = val
        state[2] = None
        return val

    return _force


def force(lazy_val):
    return lazy_val()

// Reverses the nearest same-document portal: rebuilds it dst -> src and
// deletes the original. Bound via `new_js_command _reverse_portal_dst`.
(function () {
    const api = sioyek_api;
    // current view position, restored at the end
    const {x_offset, y_offset} = api.get_json_state();
    // how far each portal's destination is from the current view
    const distance = p => Math.abs(p.dst_offset_y - y_offset);
    // p.same = src and dst both in this document; [0] = nearest dst
    const p = api.get_json_annotations().portals.filter(p => p.same)
        .sort((a, b) => distance(a) - distance(b))[0];
    if (!p) return;  // no portals, nothing to do

    // portal() is a two-step command: first call marks a pending src,
    // second call completes it with dst = current position.
    api.goto_offset(0, p.dst_offset_y);
    sioyek.portal();   // pending src = old dst
    api.goto_offset(0, p.src_offset_y);
    sioyek.portal();   // completes reversed portal: old dst -> old src
    sioyek.delete_portal();   // we're at old src: removes the original portal
    api.goto_offset(x_offset, y_offset);   // back to where the user was
})();

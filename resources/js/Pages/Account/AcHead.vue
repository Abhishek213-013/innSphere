<template>
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <h3 class="text-xl font-semibold">Chart of Accounts</h3>
        </div>

        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">Chart of Accounts</div>
                <div class="flex gap-2 prism-toggle">
                    <!-- <button @click.prevent="openCreateModal" type="button"
            class="px-3 py-2 text-sm font-medium ti-btn ti-btn-primary-full">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button> -->
                    <!--<button @click.prevent="printPage" type="button"
            class="px-3 py-2 text-sm font-medium ti-btn ti-btn-teal-full">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>-->
                </div>
            </div>
            <div class="box-body">
                <ul v-if="acHeads.length" class="tree">
                    <TreeNode v-for="head in acHeads" :key="head.id" :node="head" :selected-id="selectedId"
                        :full-chart-open="fullChartOpen" @update:selected-id="selectedId = $event" @edit="editHead"
                        @delete="deleteHead" @add-child="addChild" @view-ledger="viewLedger" />
                </ul>
                <p v-else>No account heads found.</p>
            </div>
        </div>
        <div class="flex items-center justify-end gap-2 mb-4">
            <label class="inline-flex items-center text-sm cursor-pointer">
                <input type="checkbox" v-model="fullChartOpen" class="w-4 h-4 mr-1" />
                Full Chart
            </label>
        </div>
        <MyModal v-model="showCreateModal" title="Create / Edit Account Head" :submit="submitForm"
            :loading="isSubmitting" :submitBtn="true" :closeBtn="true" submit-label="Save" close-label="Close"
            size="sm">
            <div class="mb-3">
                <label class="form-label">Name</label>
                <input v-model="form.name" type="text" class="form-control" placeholder="Enter head name" />
                <p v-if="errors.name" class="text-sm text-red-600">{{ errors.name[0] }}</p>
            </div>
            <div v-if="rootParentName" class="mb-2">
                <!--<strong>Root Parent:</strong> {{ rootParentName }}-->
                <label class="form-label">Root Parent</label>
                <input :value="rootParentName" readonly type="text" class="form-control" />
            </div>
            <div class="mb-3">
                <label class="form-label">Parent Head</label>
                <select v-model="form.parent_head_id" class="form-control">
                    <option :value="null">None (Root)</option>
                    <option v-for="head in acceptableHeads" :key="head.id" :value="head.id"
                        :disabled="head.id === editId || isDescendant(head.id, editId)">
                        {{ head.name }}
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label>
                    <input type="checkbox" :checked="isGroup" @change="onGroupChange" class="mr-2"
                        :disabled="form.children && form.children.length > 0" />
                    Is Group
                </label>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { ref, computed } from "vue";
import { router } from "@inertiajs/vue3";

import { Head, usePage } from '@inertiajs/vue3';
import CustomLayout from "@/Layouts/CustomLayout.vue";
import MyModal from "@/Components/MyModal.vue";
import TreeNode from "@/Components/TreeNode.vue";

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
    acHeads: Array,
});

const fullChartOpen = ref(false)
const selectedId = ref(null);
const showCreateModal = ref(false);
const isSubmitting = ref(false);
const editId = ref(null);
const errors = ref({});

const form = ref({
    name: "",
    parent_head_id: null,
    accept_child: false,
    children: [],
});

const openCreateModal = () => {
    editId.value = null;
    form.value = {
        name: "",
        parent_head_id: null,
        accept_child: false,
        children: [],
    };
    showCreateModal.value = true;
};

const editHead = (head) => {
    editId.value = head.id;
    form.value = {
        name: head.name,
        parent_head_id: head.parent_head_id,
        accept_child: head.accept_child,
        children: head.children || [],
    };
    showCreateModal.value = true;
};

const deleteHead = (id) => {
    if (confirm("Are you sure you want to delete this head?")) {
        router.delete(`/ac-heads/${id}`);
    }
};

const addChild = (parent) => {
    form.value = {
        name: "",
        parent_head_id: parent.id,
        accept_child: false,
        children: [],
    };
    editId.value = null;
    showCreateModal.value = true;
};

const viewLedger = (id) => {
    router.visit(`/ledger/${id}`);
};

const flatten = (heads) => {
    return heads.flatMap(h => [h, ...(h.children ? flatten(h.children) : [])])
}

const submitForm = () => {
    if (form.value.parent_head_id) {
        const parent = flatten(props.acHeads).find(h => h.id === form.value.parent_head_id)
        //if (parent?.transactions?.length > 0) {
        //  alert("Cannot add child: selected parent already has transactions.")
        //  return // stop submission
        //}
    }
    isSubmitting.value = true;
    const url = editId.value ? `/ac-heads/${editId.value}` : "/ac-heads";
    const method = editId.value ? "patch" : "post";

    router[method](url, form.value, {
        onSuccess: () => {
            showCreateModal.value = false;
            isSubmitting.value = false;
            errors.value = {};
        },
        onError: (err) => {
            errors.value = err;
            isSubmitting.value = false;
        },
    });
};


const flattenHeads = (heads) => {
    return heads.flatMap((h) => [h, ...(h.children ? flattenHeads(h.children) : [])]);
};

const isGroup = computed(() => {
    return form.value.accept_child || (form.value.children && form.value.children.length > 0)
})

const onGroupChange = (event) => {
    form.value.accept_child = event.target.checked
}


const findRootParent = (nodeId, acHeads) => {
    const nodeMap = new Map();

    const buildMap = (nodes) => {
        nodes.forEach((n) => {
            nodeMap.set(n.id, n);
            if (n.children) buildMap(n.children);
        });
    };
    buildMap(acHeads);

    let current = nodeMap.get(nodeId);
    if (!current) return null;

    while (current.parent_head_id) {
        current = nodeMap.get(current.parent_head_id);
    }
    return current; // root parent node
};

const rootParentName = computed(() => {
    if (!editId.value) return null; // add mode → no root parent
    const root = findRootParent(editId.value, props.acHeads)
    return root ? root.name : null
})


const findPredefinedAncestor = (nodeId, acHeads) => {
    const nodeMap = new Map();

    const buildMap = (nodes) => {
        nodes.forEach((n) => {
            nodeMap.set(n.id, n);
            if (n.children) buildMap(n.children);
        });
    };
    buildMap(acHeads);

    let current = nodeMap.get(nodeId);
    while (current && current.parent_head_id) {
        const parent = nodeMap.get(current.parent_head_id);
        if (parent?.predefined) {
            return parent;
        }
        current = parent;
    }
    return null;
};

const acceptableHeads = computed(() => {
    // Helper to flatten tree
    const flatten = (heads) => {
        return heads.flatMap(h => [h, ...(h.children ? flatten(h.children) : [])]);
    }

    // Add mode → all nodes
    if (!editId.value) {
        return flatten(props.acHeads);
    }

    // Edit mode → check predefined ancestor
    const predefinedAncestor = findPredefinedAncestor(editId.value, props.acHeads);

    if (predefinedAncestor) {
        const collectSubtree = (node) => {
            let result = [node];
            if (node.children) {
                node.children.forEach((child) => {
                    result = result.concat(collectSubtree(child));
                });
            }
            return result;
        };
        return collectSubtree(predefinedAncestor);
    }

    // fallback
    return flatten(props.acHeads);
});


//const acceptableHeads = computed(() => {
//  const flatten = (heads) => {
//    let result = []
//    heads.forEach((h) => {
//      result.push(h) // always push, no transaction check
//      if (h.children && h.children.length) {
//        result = result.concat(flatten(h.children))
//      }
//    })
//    return result
//  }
//  return flatten(props.acHeads)
//})

// Prevent selecting own node or descendants as parent
const isDescendant = (potentialParentId, nodeId) => {
    if (!nodeId) return false;
    const nodeMap = new Map();

    const buildMap = (nodes) => {
        nodes.forEach((n) => {
            nodeMap.set(n.id, n);
            if (n.children) buildMap(n.children);
        });
    };
    buildMap(props.acHeads);

    const checkDescendants = (currentId) => {
        const currentNode = nodeMap.get(currentId);
        if (!currentNode || !currentNode.children) return false;
        for (const child of currentNode.children) {
            if (child.id === potentialParentId) return true;
            if (checkDescendants(child.id)) return true;
        }
        return false;
    };

    return checkDescendants(nodeId);
};

const printPage = () => {
    window.print();
}


</script>

<style scoped>
.tree {
    list-style-type: none;
    padding-left: 20px;
}
</style>
